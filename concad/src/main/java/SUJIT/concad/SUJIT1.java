package SUJIT.concad;

import java.util.List;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;

@Entity

public class SUJIT1 {
	@Id
	private int id;
	private String Ques;
	@OneToMany(cascade = CascadeType.ALL)
	private List<jagan1> jag;

	public List<jagan1> getJag() {
		return jag;
	}
	public void setJag(List<jagan1> jag) {
		this.jag = jag;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getQues() {
		return Ques;
	}
	public void setQues(String ques) {
		Ques = ques;
	}
	

}
