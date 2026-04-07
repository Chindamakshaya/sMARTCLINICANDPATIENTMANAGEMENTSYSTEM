/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/UnitTests/JUnit4TestClass.java to edit this template
 */
package com.clinic.model;

import org.junit.After;
import org.junit.AfterClass;
import org.junit.Before;
import org.junit.BeforeClass;
import org.junit.Test;
import static org.junit.Assert.*;

/**
 *
 * @author user
 */
public class AdminUserTest {
    
    public AdminUserTest() {
    }
    
    @BeforeClass
    public static void setUpClass() {
    }
    
    @AfterClass
    public static void tearDownClass() {
    }
    
    @Before
    public void setUp() {
    }
    
    @After
    public void tearDown() {
    }

    /**
     * Test of getUserId method, of class AdminUser.
     */
    @Test
    public void testGetUserId() {
        System.out.println("getUserId");
        AdminUser instance = new AdminUser();
        int expResult = 0;
        int result = instance.getUserId();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of setUserId method, of class AdminUser.
     */
    @Test
    public void testSetUserId() {
        System.out.println("setUserId");
        int userId = 0;
        AdminUser instance = new AdminUser();
        instance.setUserId(userId);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getUsername method, of class AdminUser.
     */
    @Test
    public void testGetUsername() {
        System.out.println("getUsername");
        AdminUser instance = new AdminUser();
        String expResult = "";
        String result = instance.getUsername();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of setUsername method, of class AdminUser.
     */
    @Test
    public void testSetUsername() {
        System.out.println("setUsername");
        String username = "";
        AdminUser instance = new AdminUser();
        instance.setUsername(username);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getPasswordHash method, of class AdminUser.
     */
    @Test
    public void testGetPasswordHash() {
        System.out.println("getPasswordHash");
        AdminUser instance = new AdminUser();
        String expResult = "";
        String result = instance.getPasswordHash();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of setPasswordHash method, of class AdminUser.
     */
    @Test
    public void testSetPasswordHash() {
        System.out.println("setPasswordHash");
        String passwordHash = "";
        AdminUser instance = new AdminUser();
        instance.setPasswordHash(passwordHash);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getEmail method, of class AdminUser.
     */
    @Test
    public void testGetEmail() {
        System.out.println("getEmail");
        AdminUser instance = new AdminUser();
        String expResult = "";
        String result = instance.getEmail();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of setEmail method, of class AdminUser.
     */
    @Test
    public void testSetEmail() {
        System.out.println("setEmail");
        String email = "";
        AdminUser instance = new AdminUser();
        instance.setEmail(email);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getRole method, of class AdminUser.
     */
    @Test
    public void testGetRole() {
        System.out.println("getRole");
        AdminUser instance = new AdminUser();
        String expResult = "";
        String result = instance.getRole();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of setRole method, of class AdminUser.
     */
    @Test
    public void testSetRole() {
        System.out.println("setRole");
        String role = "";
        AdminUser instance = new AdminUser();
        instance.setRole(role);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of isActive method, of class AdminUser.
     */
    @Test
    public void testIsActive() {
        System.out.println("isActive");
        AdminUser instance = new AdminUser();
        boolean expResult = false;
        boolean result = instance.isActive();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of setActive method, of class AdminUser.
     */
    @Test
    public void testSetActive() {
        System.out.println("setActive");
        boolean active = false;
        AdminUser instance = new AdminUser();
        instance.setActive(active);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getCreatedDate method, of class AdminUser.
     */
    @Test
    public void testGetCreatedDate() {
        System.out.println("getCreatedDate");
        AdminUser instance = new AdminUser();
        long expResult = 0L;
        long result = instance.getCreatedDate();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of setCreatedDate method, of class AdminUser.
     */
    @Test
    public void testSetCreatedDate() {
        System.out.println("setCreatedDate");
        long createdDate = 0L;
        AdminUser instance = new AdminUser();
        instance.setCreatedDate(createdDate);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getLastLoginDate method, of class AdminUser.
     */
    @Test
    public void testGetLastLoginDate() {
        System.out.println("getLastLoginDate");
        AdminUser instance = new AdminUser();
        long expResult = 0L;
        long result = instance.getLastLoginDate();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of setLastLoginDate method, of class AdminUser.
     */
    @Test
    public void testSetLastLoginDate() {
        System.out.println("setLastLoginDate");
        long lastLoginDate = 0L;
        AdminUser instance = new AdminUser();
        instance.setLastLoginDate(lastLoginDate);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
