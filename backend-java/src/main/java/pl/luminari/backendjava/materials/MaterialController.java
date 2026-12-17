package pl.luminari.backendjava.materials;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;
import pl.luminari.backendjava.error.UnauthorizedException;

import java.io.IOException;

@RestController
@RequestMapping("/materials")
public class MaterialController {
    private final String adminKey;
    private final MaterialImportService materialImportService;

    public  MaterialController(MaterialImportService materialImportService, @Value("${luminari.admin-key}") String adminKey) {
        this.materialImportService = materialImportService;
        this.adminKey = adminKey;
    }
    @PostMapping("/import")
    public String importPdf(@RequestParam String fileName, @RequestParam Long subtopicId, @RequestHeader(value = "X-Admin-Key", required = false)  @Value("${luminari.admin-key}") String providedKey) throws IOException {
        if (!adminKey.equals(providedKey)) {
            throw new UnauthorizedException("Invalid admin key");
        }
        int count = materialImportService.importPdf(fileName, subtopicId);
        return "Saved " + count + " chunks";
    }
}
