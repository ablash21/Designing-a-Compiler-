import syntaxtree.*;
import visitor.*;

public class P3 {
   public static void main(String [] args) {
      try {
         Node root = new MiniJavaParser(System.in).Goal();
        root.accept(new GJDepthFirst<Object,Object>(),null); // Your assignment part is invoked here.
         root.accept(new pass1<Object,Object>(),null);
      }
      catch (ParseException e) {
         System.out.println("Error occured during parsing");
         System.out.println(e.toString());
      }
      catch(my_exception e){
         System.out.println(e.toString());
      }
   }
} 


