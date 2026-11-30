package visitor;
import syntaxtree.*;
import java.util.*;
public class Method_data {

      String name ; 
      String return_type; 
      LinkedHashMap<String, String> m_vars; 
      LinkedHashMap<String, String> m_args; 
      List<String> arg_types = new ArrayList<>();  
      String overridden_from = null ;
      public Method_data( String name, String return_type ) 
      {
         this.name = name;
         this.return_type = return_type;
         m_vars = new LinkedHashMap<String, String>();
         m_args = new LinkedHashMap<String, String>();

      }
}