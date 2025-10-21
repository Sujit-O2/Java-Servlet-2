package com.a.sujit;

import jakarta.xml.bind.annotation.XmlRootElement;


@XmlRootElement
public class sujit1 {
	private String name;
	private int point;
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public int getPoint() {
		return point;
	}
	public void setPoint(int point) {
		this.point = point;
	}
	

}
