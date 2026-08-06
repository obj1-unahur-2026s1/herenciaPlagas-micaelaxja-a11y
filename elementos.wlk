import plagas.*

class Elemento{

    method efectoDelAtaqueDe(unaPlaga) //abs
    method esBueno() // abs
    method recibirAtaque() //abs

}
class Hogar inherits Elemento{
    var nivelDeMugre  //numero
    var confort  //numero
    
    override method esBueno(){
        return self.nivelDeMugre() <= self.confort() /2
    }
    method confort(){
        return confort
    }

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

    method aumentarConfort(cantidad){
        confort = confort + cantidad
        return confort
    }

    method restarConfort(cantidad){
        confort = confort - cantidad
        return confort
    }
    method recibirAtaque(unaPlaga){
        return self.efectoDelAtaqueDe(unaPlaga)
    }

    override method efectoDelAtaqueDe(unaPlaga){
        return  self.aumentarMugre(unaPlaga.nivelDeDaño())
    }

}

class Huerta inherits Elemento{
    var capacidadDeProduccion // kilos
    const calidadDeCosecha

    method capacidadDeProduccion(){
        return capacidadDeProduccion
    }
    method disminuirCapacidadDeProduccion(cantidad){
        capacidadDeProduccion = capacidadDeProduccion - cantidad
    }

    override method esBueno(){
        return self.capacidadDeProduccion() > self.calidadDeCosecha()
    }

    method calidadDeCosecha(){
        return calidadDeCosecha
    }

    override method efectoDelAtaqueDe(unaPlaga){
        self.disminuirCapacidadDeProduccion(unaPlaga.nivelDeDaño() * 1.1)
        if(unaPlaga.transmiteEnfermedades()){
            self.disminuirCapacidadDeProduccion(10)
        }
    }

    method recibirAtaque(unaPlaga){
        self.efectoDelAtaqueDe(unaPlaga)
    }

}

class Mascota inherits Elemento{
    var nivelDeSalud //numero

    method nivelDeSalud(){
        return nivelDeSalud
    }

    override method esBueno(){
        return self.nivelDeSalud() > 250
    }

    override method efectoDelAtaqueDe(unaPlaga){
        if(unaPlaga.transmiteEnfermedades()){
            self.disminuirNivelDeSalud(unaPlaga.nivelDeDanio())
        }
    }

    method disminuirNivelDeSalud(unidades){
        nivelDeSalud = nivelDeSalud - unidades
    }

    method recibirAtaque(unaPlaga){
        self.efectoDelAtaqueDe(unaPlaga)
    }

}

class Barrio{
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