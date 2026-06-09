import elementos.*

class Plaga{
    var poblacion  //cantidad de bichos que la integran

    method poblacion(){
        return poblacion
    }

    method nivelDeDaño() //abstracto, cada plaga tiene su forma de hacerlo

    method transmitirEnfermedades(){ //abstracto, cada plaga tiene su forma de hacerlo
        poblacion >= 10
    }
}

class Cucarachas inherits Plaga{
    var pesoPromedio = 8

    method pesoPromedio(){
        return pesoPromedio
    }
    override method nivelDeDaño(){
        poblacion / 2
    }
    override method transmitirEnfermedades(){
        super()
        self.pesoPromedio() >= 10
    }


}
class Mosquitos inherits Plaga{

    override method nivelDeDaño(){
        return poblacion
    }

}
class Pulgas inherits Plaga{

    override method nivelDeDaño(){
        poblacion = poblacion * 2
        return poblacion    
    }
    
}
class Garrapatas inherits Pulgas{



}
