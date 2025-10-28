import persona.*
import herencia.*

class Rutina {
    var property tiempo  
    
    var property intensidad

    method caloriasQuemadas(){
        return 100 * (tiempo - self.descanso()) * self.intensidad()
    }    

    method descanso(){
        return tiempo
    }

}


/*---------------------------------------------------------------------------------
                                RUNNING
---------------------------------------------------------------------------------*/
class Running inherits Rutina {

    override method descanso(){
        if(tiempo > 20){
            return 5
        }else{
            return 2
        }
    }
  
}

/*---------------------------------------------------------------------------------
                                    REMO
---------------------------------------------------------------------------------*/
class Remo inherits Rutina {


   override method descanso(){
        return super() / 5
    }


  
}



/*---------------------------------------------------------------------------------
                                    MARATON
---------------------------------------------------------------------------------*/
class Maraton inherits Running {

    override method caloriasQuemadas() {
        return super() * 2 
    }
  
}



/*---------------------------------------------------------------------------------
                            REMO DE COMPETICION
---------------------------------------------------------------------------------*/
class RemoDeCompeticion inherits Remo{
    
    //override method intensidad() = 1.7
    
    override method descanso(){
       if(super() <= 2 ){
            return 2
        }else{
            return super() - 3
        }   
    }

}