package com.vicentemilla.eploradorderecetas.comvicentemillacontroladores;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.NoHandlerFoundException;

@ControllerAdvice
public class ErrorController {

    @ExceptionHandler(NoHandlerFoundException.class)
    public String handleNotFound(NoHandlerFoundException ex, Model model) {
        model.addAttribute("error", "Página no encontrada");
        model.addAttribute("message", "La página que buscas no existe.");
        return "error";
    }

    @ExceptionHandler(Exception.class)
    public String handleGeneral(Exception ex, Model model) {
        model.addAttribute("error", "Error interno del servidor");
        model.addAttribute("message", "Ha ocurrido un error inesperado. Por favor, inténtalo de nuevo.");
        return "error";
    }
}
