import syntaxtree.*;
import visitor.*;

public class P6 {
   public static void main(String [] args) {
      try {
         Node root = new MiniRAParser(System.in).Goal();
         root.accept(new pass1<Object, Object>(), null); 
         // root.accept(new pass2<Object, Object>(), null); 

      }
      catch (ParseException e) {
         System.out.println(e.toString());
      }
   }
} 
