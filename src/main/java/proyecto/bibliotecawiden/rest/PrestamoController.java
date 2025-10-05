package proyecto.bibliotecawiden.rest;

import proyecto.bibliotecawiden.entidades.Prestamo;
import proyecto.bibliotecawiden.negocio.PrestamoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/prestamos")
public class PrestamoController {

    @Autowired
    private PrestamoService prestamoService;

    @GetMapping
    public List<Prestamo> obtenerTodos() {
        return prestamoService.obtenerTodos();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Prestamo> obtenerPorId(@PathVariable Long id) {
        return prestamoService.obtenerPorId(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public Prestamo crear(@RequestBody Prestamo prestamo) {
        return prestamoService.guardar(prestamo);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Prestamo> actualizar(@PathVariable Long id, @RequestBody Prestamo prestamo) {
        if (!prestamoService.obtenerPorId(id).isPresent()) {
            return ResponseEntity.notFound().build();
        }
        prestamo.setId(id);
        return ResponseEntity.ok(prestamoService.guardar(prestamo));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable Long id) {
        if (!prestamoService.obtenerPorId(id).isPresent()) {
            return ResponseEntity.notFound().build();
        }
        prestamoService.eliminar(id);
        return ResponseEntity.noContent().build();
    }
}