package pl.luminari.backendjava.materials;

import org.junit.jupiter.api.Test;
import pl.luminari.backendjava.error.UnauthorizedException;

import java.io.IOException;

import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.*;


public class MaterialControllerTest {
    MaterialImportService materialImportService = mock(MaterialImportService.class);
    MaterialController materialController = new MaterialController(materialImportService, "secret-key");

    @Test
    void invalidSecretKey() throws IOException {
        assertThrows(UnauthorizedException.class, () -> materialController.importPdf("bio.pdf", 1L, "wrong-key"));
        verify(materialImportService, never()).importPdf(any(), any());
    }


}
