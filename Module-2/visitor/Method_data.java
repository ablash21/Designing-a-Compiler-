package visitor;
import syntaxtree.*;
import java.util.*;
public class Method_data {

      String name ; 
      String return_type; 
      HashMap<String, String> m_vars; 
      HashMap<String, String> m_args; 
      List<String> arg_types = new ArrayList<>();  

      public Method_data( String name, String return_type ) 
      {
         this.name = name;
         this.return_type = return_type;
         m_vars = new HashMap<String, String>();
         m_args = new HashMap<String, String>();

      }
}