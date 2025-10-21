package com.a.sujit;

import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;

@Path("suu1")
public class sujitReso {
	@GET
	@Produces(MediaType.APPLICATION_JSON)
	public sujit1 gay() {
		System.out.print("goo");
		sujit1 ss=new sujit1();
		ss.setName("sujit swain");
		ss.setPoint(100);
		return ss;
	}
	

}
