package com.hospital.management;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/hospital")
public class HospitalController {

    @Autowired
    private PatientRepository patientRepository;

    @Autowired
    private DoctorRepository doctorRepository;

    @Autowired
    private AppointmentRepository appointmentRepository;


    @PostMapping("/patients")
    public ResponseEntity<String> addPatient(@RequestBody Patient patient) {
        patientRepository.save(patient);
        return new ResponseEntity<>("Patient added successfully!", HttpStatus.CREATED);
    }

    @GetMapping("/patients")
    public List<Patient> viewPatients() {
        return patientRepository.findAll();
    }


    @PostMapping("/doctors")
    public ResponseEntity<String> addDoctor(@RequestBody Doctor doctor) {
        doctorRepository.save(doctor);
        return new ResponseEntity<>("Doctor added successfully!", HttpStatus.CREATED);
    }

    @GetMapping("/doctors")
    public List<Doctor> viewDoctors() {
        return doctorRepository.findAll();
    }


    @PostMapping("/appointments")
    public ResponseEntity<String> bookAppointment(@RequestBody Appointment appointment) {


        boolean patientExists = patientRepository.existsById(appointment.getPatientId());
        boolean doctorExists = doctorRepository.existsById(appointment.getDoctorId());

        if (patientExists && doctorExists) {


            long count = appointmentRepository.countByDoctorIdAndAppointmentDate(
                    appointment.getDoctorId(),
                    appointment.getAppointmentDate()
            );

            if (count == 0) {
                appointmentRepository.save(appointment);
                return new ResponseEntity<>("Appointment booked successfully!", HttpStatus.CREATED);
            } else {
                return new ResponseEntity<>("Doctor not available on this date!", HttpStatus.BAD_REQUEST);
            }
        } else {
            return new ResponseEntity<>("Either Patient or Doctor doesn't exist!", HttpStatus.NOT_FOUND);
        }
    }
}