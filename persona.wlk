import rutinas.*
import herencia.*




class Persona {
    var property peso 
    var property rutina  

    method kilosPorCaloriaQuePierde(){
        return
    }  
    
    method realizarRutina(){
        return self.peso() -  (self.rutina().caloriasQuemadas() / self.kilosPorCaloriaQuePierde())
    }

    method pesoPerdidoPorRutina(){
        return 
    }

}




/*---------------------------------------------------------------------------------
                                SEDENTARIO
---------------------------------------------------------------------------------*/

class Sedentaria inherits Persona{

    override method kilosPorCaloriaQuePierde(){
        return 7000
    } 

    override method realizarRutina(){
        if(self.peso() > 50){
           return super()
        }else{
            return self.peso()
        }   
    }
}



/*---------------------------------------------------------------------------------
                                ATLETA
---------------------------------------------------------------------------------*/

class Atletas inherits Persona{
    
    override method kilosPorCaloriaQuePierde() = 8000


    override method realizarRutina(){
        if(self.rutina().caloriasQuemadas() > 10000){
           return self.peso() -  ((self.rutina().caloriasQuemadas() / self.kilosPorCaloriaQuePierde())-1) 
        }else{
            return self.peso()
        }   
    }
}
