import plagas.*

class Elemento{
    var property esBueno 

    method esBueno()

    method efectoDelAtaqueDe(unaPlaga)

    method recibirAtaque(unaPlaga){
        self.efectoDelAtaqueDe(unaPlaga)
    }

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
    override method efectoDelAtaqueDe(unaPlaga){
        return  self.aumentarMugre(unaPlaga.nivelDeDaño())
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
        
    }
    method restarCapacidadDeProduccion(kilos){
        return  cantidadDeKilos - kilos
    }

    method calidadDeCosecha(){
        return calidadDeCosecha
    }

    override method esBueno(){
        return self.capacidadDeProduccion() > calidadDeCosecha
    }
    override method efectoDelAtaqueDe(unaPlaga){
        self.capacidadDeProduccion() - (unaPlaga.nivelDeDaño() * 1.1)
        if(unaPlaga.transmitirEnfermedades()){
            self.capacidadDeProduccion() - self.restarCapacidadDeProduccion(10)
        }
    }
}

class Mascota inherits Elemento{
    var nivelDeSalud //numero

    method nivelDeSalud(){
        return nivelDeSalud
    }
    method aumentarNivelDeSalud(unidades){
        return nivelDeSalud + unidades
    }
    method disminuirNivelDeSalud(unidades){
        return nivelDeSalud - unidades
    }
    override method esBueno(){
        return nivelDeSalud > 250
    }
    override method efectoDelAtaqueDe(unaPlaga){
        if(unaPlaga.transmitirEnfermedades()){
            self.disminuirNivelDeSalud(unaPlaga.nivelDeDaño())
        }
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