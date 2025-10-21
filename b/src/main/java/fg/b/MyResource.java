package fg.b;

import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;


@Path("myresource")
public class MyResource {

    
    @GET
    public String getIt() {
        return "Got it!";
    }
}
