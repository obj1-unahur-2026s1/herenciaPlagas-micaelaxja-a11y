import plagas.*

class Elemento{
    var property esBueno 

    method esBueno()

}
class Hogar inherits Elemento{
    var nivelDeMugre  //numero
    var confort  //numero

    method nivelDeMugre(){
        return nivelDeMugre
    }
    method aumentarMugre(nivel){
        nivelDeMugre = nivelDeMugre + nivel
        return nivelDeMugre
    } 
    method disminuirMugre(nivel){
        nivelDeMugre = nivelDeMugre - nivel
        return nivelDeMugre
    
    }
    method nuevoValor(valor) {
        nivelDeMugre = valor
    }
    
    method confort()

    method aumentarConfort(cantidad){
        confort = confort + cantidad
        return confort
    }
    method restarConfort(cantidad){
        confort = confort - cantidad
        return confort
    }
    override method esBueno(){
        return self.nivelDeMugre() <= self.confort()/2
    }

}

class Huerta inherits Elemento{
    var cantidadDeKilos
    const calidadDeCosecha

    method capacidadDeProduccion(){
        return cantidadDeKilos
    }
    method sumarCapacidadDeProduccion(kilos){
        cantidadDeKilos = cantidadDeKilos + kilos
        return cantidadDeKilos
    }

    method calidadDeCosecha(){
        return calidadDeCosecha
    }

    override method esBueno(){
        return self.capacidadDeProduccion() > calidadDeCosecha
    }
}

class Mascota inherits Elemento{
    var nivelDeSalud //numero

    method nivelDeSalud(){
        return nivelDeSalud
    }
    method aumentarNivelDeSalud(unidades){
        nivelDeSalud = nivelDeSalud + unidades
        return nivelDeSalud
    }
    override method esBueno(){
        return nivelDeSalud > 250
    }
}

object barrio{
    const elementos = []

    method esCopado(){
        return self.elementosBuenos() > self.elementosMalos()
    }

    method elementosBuenos() {
        return elementos.count({e=>e.esBueno()})
    
    }
    method elementosMalos(){
        return elementos.count({e=>not e.esBueno()})
    }
}