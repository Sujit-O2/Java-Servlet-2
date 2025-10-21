package SUJIT.HQL;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;

import jakarta.transaction.Transaction;




/**
 * Hello world!
 *
 */
public class App 
{
    public static void main( String[] args )
    {
    	Studet su=new Studet();
    	su.setId(12);
    	su.setName("jagan swain");
    	su.setBranch("CSE");
    			
       Configuration con =new Configuration().configure().addAnnotatedClass(Studet.class);
       SessionFactory sf= con.buildSessionFactory();
       Session ss=sf.openSession();
     
       
      ss.beginTransaction();
//       		       ss.persist(su);
//   
       String q="from Studet";
       Query<Studet> qq= ss.createQuery(q,Studet.class);
       List<Studet> li=qq.list(); 
       for(Studet s: li) {
    	   System.out.println(s.getName()+s.getBranch());
       }
//       qq=ss.createQuery("delete from Studet where id=:p");
       qq=ss.createQuery("update Studet set branch='cst' where id=:p",Studet.class);
       qq.setParameter("p", 12);
       int qw=qq.executeUpdate();
       System.out.println(qw);
       ss.getTransaction().commit();
  
        
       ss.close();
       sf.close();
    }
}
