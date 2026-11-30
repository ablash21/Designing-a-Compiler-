package visitor;
import syntaxtree.*;
import java.util.*;
public class class_data {

      String name ; 
      HashMap<String, String> m_fields; 
      HashMap<String, Method_data> m_methods; 
      String parent_name ;
      
      public class_data( String name ) 
      {
         this.name = name;
         parent_name = null ;
         m_fields = new HashMap<String, String>();
         m_methods = new HashMap<String, Method_data>();

      }
}