package com.vicentemilla.eploradorderecetas.comvicentemillacontroladores;

import java.util.HashMap;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class ControladorRecetas {
    private static HashMap<String, String[]> recetasConIngredientes = new HashMap<>();
    
    public ControladorRecetas() {
        String[] pizza = {"Pan", "Salsa de tomate", "Queso", "Pepperoni"};
        recetasConIngredientes.put("Pizza", pizza);
        String[] espagueti = {"Pasta", "Salsa de tomate", "Carne molida", "Queso parmesano"};
        recetasConIngredientes.put("Espagueti", espagueti);
        String[] lasaña = {"Pasta", "Salsa de tomate", "Queso", "Albahaca", "Espinaca", "Champiñones"};
        recetasConIngredientes.put("Lasaña", lasaña);
    }

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("mensaje", "Bienvenido al Explorador de Recetas");
        return "index";
    }

    @GetMapping("/recetas")
    public String obtenerTodasLasRecetas(Model modelo) {
        modelo.addAttribute("recetasMap", recetasConIngredientes);
        return "recetas";
    }

    @GetMapping("/recetas/{nombre}")
    public String obtenerRecetaPorNombre(@PathVariable String nombre, Model modelo) {
        String nombreNormalizado = nombre.substring(0, 1).toUpperCase() + nombre.substring(1).toLowerCase();
        
        if (recetasConIngredientes.containsKey(nombreNormalizado)) {
            String[] ingredientes = recetasConIngredientes.get(nombreNormalizado);
            modelo.addAttribute("nombreReceta", nombreNormalizado);
            modelo.addAttribute("ingredientes", ingredientes);
            modelo.addAttribute("existeReceta", true);
        } else {
            modelo.addAttribute("mensajeError", "La receta no se encuentra en nuestra lista.");
            modelo.addAttribute("existeReceta", false);
            modelo.addAttribute("nombreBuscado", nombre);
        }
        return "detalleRecetas";
    }
}