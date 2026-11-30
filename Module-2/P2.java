import syntaxtree.*;
import visitor.*;

public class P2 {
   public static void main(String [] args) {
      try {
         Node root = new MiniJavaParser(System.in).Goal();
         root.accept(new GJDepthFirst<Object,Object>(),null); // Your assignment part is invoked here.
         root.accept(new GJDepthFirst2<Object,Object>(),null); 
         root.accept(new GJDepthFirst3<Object,Object>(),null); 
         System.out.println("Program type checked successfully"); 
      }
      catch(my_exception e){

         // System.out.println("type_error: "+e.toString());
         // System.out.println(SymbolTable.Symbol_error+""+SymbolTable.Type_error);
         if(SymbolTable.Symbol_error)
            System.out.println("Symbol not found");
         else if(SymbolTable.Type_error)
            System.out.println("Type error");
            
      
      }
      catch (Exception e) {
         System.out.println("Type error");
      }
   }

  

} 
