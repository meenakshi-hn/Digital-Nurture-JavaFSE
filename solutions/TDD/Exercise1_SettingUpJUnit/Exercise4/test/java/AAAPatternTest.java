package solutions.TDD.Exercise1_SettingUpJUnit.Exercise4.test.java;

import org.junit.Before;
import org.junit.After;
import org.junit.Test;
import static org.junit.Assert.*;

public class AAAPatternTest {

    private int num1;
    private int num2;

    @Before
    public void setUp() {
        System.out.println("Setting up...");
        num1 = 10;
        num2 = 20;
    }

    @After
    public void tearDown() {
        System.out.println("Cleaning up...");
    }

    @Test
    public void testAddition() {

        // Arrange
        int expected = 30;

        // Act
        int result = num1 + num2;

        // Assert
        assertEquals(expected, result);
    }

    @Test
    public void testSubtraction() {

        // Arrange
        int expected = 10;

        // Act
        int result = num2 - num1;

        // Assert
        assertEquals(expected, result);
    }
}
