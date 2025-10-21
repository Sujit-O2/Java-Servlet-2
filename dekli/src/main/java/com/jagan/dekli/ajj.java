package com.jagan.dekli;

import java.util.ArrayList;
import java.util.List;

import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

@Path("/suu")
public class ajj {
	@GET
	@Produces(MediaType.APPLICATION_XML)
	  public sujit getIt() {
	    	sujit sujit1 =new sujit();
	    	sujit1.setRl(10);
	    	sujit1.setSuu("sujitswain");
	    	List<sujit>aa= new ArrayList<>();
	    	aa.add(sujit1);
	        return sujit1 ;
	    }
	

}
