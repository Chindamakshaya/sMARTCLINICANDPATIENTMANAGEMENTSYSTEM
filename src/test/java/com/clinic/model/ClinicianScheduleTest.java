package com.clinic.model;

import org.junit.Test;
import static org.junit.Assert.*;

public class ClinicianScheduleTest {

    @Test
    public void testGetAndSetScheduleId() {
        ClinicianSchedule instance = new ClinicianSchedule();
        instance.setScheduleId(10);
        assertEquals(10, instance.getScheduleId());
    }

    @Test
    public void testGetAndSetClinicianId() {
        ClinicianSchedule instance = new ClinicianSchedule();
        instance.setClinicianId(5);
        assertEquals(5, instance.getClinicianId());
    }

    @Test
    public void testGetAndSetDayOfWeek() {
        ClinicianSchedule instance = new ClinicianSchedule();
        instance.setDayOfWeek("Monday");
        assertEquals("Monday", instance.getDayOfWeek());
    }

    @Test
    public void testGetAndSetStartTime() {
        ClinicianSchedule instance = new ClinicianSchedule();
        instance.setStartTime("09:00");
        assertEquals("09:00", instance.getStartTime());
    }

    @Test
    public void testGetAndSetEndTime() {
        ClinicianSchedule instance = new ClinicianSchedule();
        instance.setEndTime("17:00");
        assertEquals("17:00", instance.getEndTime());
    }

    @Test
    public void testIsWorkingAndSetWorking() {
        ClinicianSchedule instance = new ClinicianSchedule();
        instance.setWorking(true);
        assertTrue(instance.isWorking());
    }
}