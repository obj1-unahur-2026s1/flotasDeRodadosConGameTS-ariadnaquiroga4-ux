import wollok.game.*
class rodado {
  method capacidad() {}
  method velocidadMaxima() {}
  method color() {}
  method peso() {}
}

class chevroletCorsa inherits rodado {
  const property color
  const posicionesRecorridas = []
  var position = game.at(0,0)  //(x,y)
  method position() = position
  override method capacidad() = 4
  override method velocidadMaxima() = 150
  override method peso() = 1300
  method cambiarPosicion(nuevaPosicion) {
    position = nuevaPosicion
    posicionesRecorridas.add(position)
  }
  method pasoPor(posicion) {
    return posicionesRecorridas.contains(posicion)
  }
  method pasoPorFila(numero) {
    return posicionesRecorridas.any({p => p.y() == numero})
  }
  method recorrioFilas(listNrs) {
    return listNrs.all({l => self.pasoPorFila(l)})
  }
}
class renaultKwid inherits rodado {
  var tanqueAdicional = true
  var peso = 1200
  override method capacidad(){
    if(tanqueAdicional){
      4
    } else {
      3
    }
  }
  override method velocidadMaxima() {
    if(tanqueAdicional) {
      120
    } else {
      110
    }
  }
  override method peso() {
    if(tanqueAdicional){
      peso += 150
    }
  }
  override method color() = "Azul"
  method hayTanque() {
    tanqueAdicional = true
  }
  method noHayTanque() {
    tanqueAdicional = false
  }
}
object interiorComodo {
  method capacidad() = 5
  method peso() = 700  
}
object interiorPopular {
  method capacidad() = 12
  method peso() = 1000
}

object motorPulenta {
  method peso() = 800
  method velocidadMaxima() = 130
}
object motorBataton {
  method peso() = 500
  method velocidadMaxima() = 80  
}
object trafic {
  var motor = motorBataton
  var interior = interiorPopular
  method capacidad() = interior.capacidad()
  method velocidadMaxima() = motor.velocidadMaxima() 
  method peso() = 4000 + motor.peso() + interior.peso()
  method color() = "blanco" 
}

class autosEspeciales {
  const property color
  const property velocidadMaxima 
  const property peso 
  const property capacidad 
}

class dependencia {
  var flotaRodados = []
  var empleados = 0
  var pedidosHechos = []
  method agregarAFlota(rodado) {
    flotaRodados.add(rodado)
  }
  method quitarDeFlota(rodado) {
    flotaRodados.remove(rodado)
  }
  method pesoTotalFlota() {
    return flotaRodados.sum({f => f.peso()})
  }
  method estaBienEquipada() {
    return flotaRodados.size() == 3 && flotaRodados.all({f => f.velocidadMaxima() >= 100})
  }
  method capacidadTotalEnColor(color) {
    return flotaRodados.filter({r => r.color() == color}).sum({r => r.capacidad()})
  }
  method colorDeRodadoMasRapido() {
    return flotaRodados.max({r => r.velocidadMaxima()}).color()
  }
  method capacidadFaltante() {
    return empleados - (flotaRodados.sum({f => f.capacidad()}))
  }
  method esGrande() {
    return empleados >= 40 && flotaRodados.size() == 5
  }
  method totalPasajerosEnLosPedidos() {
    return pedidosHechos.sum({p => p.cantPasajeros()})
  }
  method pedidoRegistradoNoSatisfecho() {
    return pedidosHechos.filter({p => !flotaRodados.any({auto => p.puedeSatisfacerUnPedido(auto)})})
  } // pedidosHechos.filter({p => p.puedeSatisfacerUnPedido(flotaRodados.any)})
  method esColorIncompatibleParaPedidosRegistrados(color) {
    return pedidosHechos.all({p => !p.coloresIncompatibles().contains(color)})
  }
  method relajarTodosLosPedidos() {
    pedidosHechos.forEach({p => p.relajar()})
  }
}

class pedidos inherits dependencia {
  var coloresIncompatibles = []
  method distancia() = 0
  method tiempoMaximo() = 0
  method cantPasajeros() = 0
  method coloresIncompatibles() = coloresIncompatibles
  method velocidadRequerida() {
    return self.distancia() / self.tiempoMaximo()
  }
  method puedeSatisfacerUnPedido(auto) { 
    auto.velocidadMaxima() > self.velocidadRequerida() + 10 && auto.capacidad() >= self.cantPasajeros() && !coloresIncompatibles.contains(auto.color())
  }
  method acelerar() {
     flotaRodados.tiempoMaximo() - 1
  }
  method relajar() {
     flotaRodados.tiempoMaximo() + 1
  }
}
