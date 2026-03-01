package org.mypackage.hello;

import java.time.LocalDate;
import java.time.Period;
import java.time.format.DateTimeFormatter;
import java.util.Calendar;

public class NameHandler {
    private String name;
    private String birthdate;

    public NameHandler() {
        this.name = null;
        this.birthdate = null;
    }
    
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getBirthdate() {
        return birthdate;
    }

    public void setBirthdate(String birthdate) {
        this.birthdate = birthdate;
    }

    // Calcular la edad a partir de la fecha de nacimiento
    public int getAge() {
        if (this.birthdate == null || this.birthdate.isEmpty()) {
            return 0;
        }
        try {
            // Define el formato de la fecha
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
            LocalDate birthDate = LocalDate.parse(this.birthdate, formatter);
            LocalDate currentDate = LocalDate.now();

            // Calcula el período entre las dos fechas
            Period period = Period.between(birthDate, currentDate);
            return period.getYears(); // Devuelve los años cumplidos
        } catch (Exception e) {
            // En caso de error de formato, devolver 0
            e.printStackTrace(); // Para depuración
            return 0;
        }
    }
    public String getGreeting() {
        Calendar now = Calendar.getInstance();
        int hour = now.get(Calendar.HOUR_OF_DAY); 

        if (hour >= 6 && hour < 12) {
            return "Buenos días";
        } else if (hour >= 12 && hour < 20) {
            return "Buenas tardes";
        } else {
            return "Buenas noches";
        }
    }
}