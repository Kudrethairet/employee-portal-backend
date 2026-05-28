package employeesPortal.com.example.demo;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/employees")
@CrossOrigin(origins = "http://localhost:5173")
public class EmployeeController {
    private final EmployeeRepository repository;

    public EmployeeController(EmployeeRepository repository) {
        this.repository = repository;
    }

    @GetMapping
    public List<Employees> getAll() {
        return repository.findAll();
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody LoginRequest request) {
        return repository.findAll().stream()
                .filter(e -> e.getEmail().equals(request.email) && e.getPassword().equals(request.password))
                .findFirst()
                // If match found, return the Employee object
                .map(user -> ResponseEntity.ok((Object) user))
                // If no match found, return the error message
                .orElse(ResponseEntity.status(401).body("Invalid credentials"));
    }
}