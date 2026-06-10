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
    method efectoDeAtaque(){
        poblacion * 1.1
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
    override method efectoDeAtaque(){
        super()
        self.pesoPromedio() + 2
    }
    method atacarA(unElemento){
        self.efectoDeAtaque()
        unElemento.recibirAtaque()
    }


}
class Mosquitos inherits Plaga{

    override method nivelDeDaño(){
        return poblacion
    }
    override method transmitirEnfermedades(){
        super()
        poblacion % 3 == 0
    }

}
class Pulgas inherits Plaga{

    override method nivelDeDaño(){
        poblacion = poblacion * 2
        
    }
    
}
class Garrapatas inherits Pulgas{

    override method efectoDeAtaque(){
        poblacion * 0.2
    }
}
