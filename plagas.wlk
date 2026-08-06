import elementos.*

class Plaga{
    var poblacion  //cantidad de bichos que la integran

    method poblacion(){
        return poblacion
    }

    method nivelDeDanio() //abs

    method transmiteEnfermedades(){
        return poblacion >= 10
    }

    method atacar(unElemento){
        self.efectoDeAtaque()
        unElemento.recibirAtaque(self)

    }

    method efectoDeAtaque(){
        return self.poblacion() + poblacion * 0.1
    }

    
}

class Cucaracha inherits Plaga{
    var pesoPromedio = 8

    method pesoPromedio(){
        return pesoPromedio
    }
    override method nivelDeDanio(){
        self.poblacion() / 2
    }
    
    override method transmiteEnfermedades(){
        return super() and
        self.pesoPromedio() >= 10
    }

    override method efectoDeAtaque(){
        return super() 
        self.pesoPromedio() + 2
    }

}

class Pulga inherits Plaga{

    override method nivelDeDanio(){
        return self.poblacion() * 2
        
    }
}

class Garrapata inherits Pulga{

    override method efectoDeAtaque(){
        return self.poblacion() + self.poblacion() *0.2
    }
    
}
class Mosquito inherits Plaga{

    override method nivelDeDanio(){
        return self.poblacion()
    }
    override method transmiteEnfermedades(){
        return super() and
        self.poblacion() % 3 == 0
    }

}


