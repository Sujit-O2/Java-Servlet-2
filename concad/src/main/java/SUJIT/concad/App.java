package SUJIT.concad;

import java.util.ArrayList;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;



/**
 * Hello world!
 *
 */
public class App 
{
    public static void main( String[] args )
    {
       Configuration con =new Configuration().configure().addAnnotatedClass(SUJIT1.class).addAnnotatedClass(jagan1.class);
       SessionFactory sf=con.buildSessionFactory();
       Session ss= sf.openSession();
       SUJIT1 ss1=new SUJIT1();
       ss1.setId(10);
       ss1.setQues("what is youe name");
       jagan1 jj=new jagan1();
       jj.setId(1);
       jj.setAns("sujit swain");
       jj.setSu(ss1);
       jagan1 j1=new jagan1();
       j1.setId(2);
       j1.setAns("rudra narayana swain");
       j1.setSu(ss1);
       List<jagan1> ls1 = new ArrayList<jagan1>();
       ls1.addLast(j1);
       ls1.add(jj);
       ss1.setJag(ls1);
       ss.beginTransaction();
       ss.persist(ss1);
       ss.getTransaction().commit();
       ss.close();
       sf.close();
       
       
       
    }
}
