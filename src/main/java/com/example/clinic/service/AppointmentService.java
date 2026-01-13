package com.example.clinic.service;

import com.example.clinic.model.Appointment;
import com.example.clinic.model.AppointmentStatus;
import com.example.clinic.model.Doctor;
import com.example.clinic.model.Patient;
import com.example.clinic.repository.AppointmentRepository;
import com.example.clinic.repository.DoctorRepository;
import com.example.clinic.repository.PatientRepository;
import com.example.clinic.exception.AppointmentConflictException;
import com.example.clinic.exception.InvalidTimeException;
import com.example.clinic.exception.ResourceNotFoundException;
import org.springframework.stereotype.Service;
import java.time.LocalTime;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class AppointmentService {
    private final AppointmentRepository appointmentRepository;
    private final DoctorRepository doctorRepository;
    private final PatientRepository patientRepository;

    public AppointmentService(AppointmentRepository appointmentRepository,
            DoctorRepository doctorRepository,
            PatientRepository patientRepository) {
        this.appointmentRepository = appointmentRepository;
        this.doctorRepository = doctorRepository;
        this.patientRepository = patientRepository;
    }

    public Appointment bookAppointment(Long patientId, Long doctorId, LocalDate date, LocalTime time, String symptoms) {
        // Validation Rule 2: Working Hours (9 AM - 5 PM)
        if (time.isBefore(LocalTime.of(9, 0)) || time.isAfter(LocalTime.of(17, 0))) {
            throw new InvalidTimeException("Appointments only available between 9 AM and 5 PM");
        }

        // Validation Rule 1: Prevent Double Booking
        Optional<Appointment> conflict = appointmentRepository
                .findByDoctorIdAndAppointmentDateAndAppointmentTime(doctorId, date, time);
        if (conflict.isPresent() && conflict.get().getStatus() != AppointmentStatus.CANCELLED) {
            throw new AppointmentConflictException("Doctor is already booked at this time");
        }

        Doctor doctor = doctorRepository.findById(doctorId)
                .orElseThrow(() -> new ResourceNotFoundException("Doctor not found"));
        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new ResourceNotFoundException("Patient not found"));

        Appointment appointment = new Appointment();
        appointment.setPatient(patient);
        appointment.setDoctor(doctor);
        appointment.setAppointmentDate(date);
        appointment.setAppointmentTime(time);
        appointment.setStatus(AppointmentStatus.PENDING);
        appointment.setSymptoms(symptoms);

        return appointmentRepository.save(appointment);
    }

    public List<Appointment> getAppointmentsByPatient(Long patientId) {
        return appointmentRepository.findByPatientId(patientId);
    }

    public List<Appointment> getAppointmentsByDoctor(Long doctorId) {
        return appointmentRepository.findByDoctorId(doctorId);
    }

    public Appointment getAppointmentById(Long id) {
        return appointmentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Appointment not found"));
    }

    public Appointment rescheduleAppointment(Long id, LocalDate newDate, LocalTime newTime) {
        Appointment appointment = getAppointmentById(id);

        if (newTime.isBefore(LocalTime.of(9, 0)) || newTime.isAfter(LocalTime.of(17, 0))) {
            throw new InvalidTimeException("Appointments only available between 9 AM and 5 PM");
        }

        Optional<Appointment> conflict = appointmentRepository.findByDoctorIdAndAppointmentDateAndAppointmentTime(
                appointment.getDoctor().getId(), newDate, newTime);

        if (conflict.isPresent() && !conflict.get().getId().equals(id)
                && conflict.get().getStatus() != AppointmentStatus.CANCELLED) {
            throw new AppointmentConflictException("Doctor is already booked at this time");
        }

        appointment.setAppointmentDate(newDate);
        appointment.setAppointmentTime(newTime);
        return appointmentRepository.save(appointment);
    }

    public void cancelAppointment(Long id) {
        Appointment appointment = getAppointmentById(id);
        appointment.setStatus(AppointmentStatus.CANCELLED);
        appointmentRepository.save(appointment);
    }
}
