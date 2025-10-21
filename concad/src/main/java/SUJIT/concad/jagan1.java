package SUJIT.concad;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.ManyToOne;

@Entity
public class jagan1 {
	@Id
	private int id;
	private String ans;
	@ManyToOne
	private SUJIT1 su;
	
	public SUJIT1 getSu() {
		return su;
	}
	public void setSu(SUJIT1 su) {
		this.su = su;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getAns() {
		return ans;
	}
	public void setAns(String ans) {
		this.ans = ans;
	}
	

}
