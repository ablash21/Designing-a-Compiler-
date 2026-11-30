package visitor;
import syntaxtree.*;
import java.util.*;
public class class_data  {

      String name ; 
      LinkedHashMap<String, String> m_fields; 
      HashMap<String, Method_data> m_methods; 
      String parent_name ;
      boolean visited = false ;
      List<String>method_ord = new ArrayList<>();  
      int method_count = 0 ;
      int field_count = 0 ;
      public class_data( String name ) 
      {
         this.name = name;
         parent_name = null ;
         m_fields = new LinkedHashMap<String, String>();
         m_methods = new HashMap<String, Method_data>();

      }
}