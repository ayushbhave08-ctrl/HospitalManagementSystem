package com.hospital.management;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface AppointmentRepository extends JpaRepository<Appointment, Integer> {
    long countByDoctorIdAndAppointmentDate(int doctorId, String appointmentDate);
}