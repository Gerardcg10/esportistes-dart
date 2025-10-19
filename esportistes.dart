void main(){
  
  //objecte Araujo
 JugadorFutbol araujo = JugadorFutbol('Ronald Araujo', 'FC Barcelona', DateTime(2027, 6, 30), DateTime(1999,3,7),'Uruguai','Futbol');
  
  print(araujo.toString());
  
  print('Gol de falta: ${araujo.picarFalta(false)}');
  print('Gol de penal: ${araujo.picarPenal(true)}');


 //objecte Nadji
 JugadorBasket nadji = JugadorBasket('James Nadji', 'FC Barcelona', DateTime(2004,08,14),DateTime(2025,6,30),'Nigèria','Basket');

  print(nadji.toString());

  print('Tir lliure: ${nadji.tirarCistellaTirLliure(true)}');
  print('Cistella de dos punts: ${nadji.tirarCistellaDeDosPunts(false)}');
  print('Triple: ${nadji.tirarCistellaDeTresPunts(true)}');
 }

// classe abstracta ESPORTISTA
abstract class Esportista {
  DateTime? dataNeixement;
  String? nacionalitat;
  String? nomEsport;
  
  // constructor Esportista, on rebem els paràmetres
  Esportista(this.dataNeixement,this.nacionalitat,this.nomEsport){
  }
  
@override
String toString(){
  return '$dataNeixement - $nacionalitat - $nomEsport';
}
}

// classe abstracta EsportistaEquip

abstract class EsportistaEquip extends Esportista{
  String? nomJugador;
  String? nomEquip;
  DateTime? dataFiContracte;
  
  // constructor EsporistaEquip, on rebem els paràmetres
  
  EsportistaEquip(this.nomJugador,this.nomEquip,this.dataFiContracte, DateTime? dataNeixement, String? nacionalitat, String? nomEsport) : super(dataNeixement, nacionalitat, nomEsport);
    
  
  @override
  String toString(){
    return '$nomJugador - $nomEquip - $dataFiContracte - $dataNeixement - $nacionalitat - $nomEsport';
  }
}

// classe jugador FUTBOL

class JugadorFutbol extends EsportistaEquip with Futbol{
  
  // Constructor JugadorFutbol, en aquest cas, només rebrà les propietats de les classes heredades
  JugadorFutbol(String? nomJugador, String? nomEquip, DateTime? dataFiContracte, DateTime? dataNeixement, String? nacionalitat, String? nomEsport) : super(nomJugador, nomEquip, dataFiContracte, dataNeixement, nacionalitat, 'Futbol');
  
  @override
  String toString() {
    return '$nomJugador - $nomEquip - $dataFiContracte - $dataNeixement - $nacionalitat - $nomEsport';
  }

}

// classe jugador BASKET

class JugadorBasket extends EsportistaEquip with Basket{
  
  // Constructor JugadorBasket, en aquest cas, només rebrà les propietats de les classes heredades
  
  JugadorBasket(String? nomJugador, String? nomEquip, DateTime? dataFiContracte, DateTime? dataNeixement, String? nacionalitat, String? nomEsport) : super(nomJugador, nomEquip, dataFiContracte, dataNeixement, nacionalitat, 'Basket');
 
  @override
  String toString() {
    return '$nomJugador - $nomEquip - $dataFiContracte - $dataNeixement - $nacionalitat - $nomEsport';
  }
  
}
// MIXIN BASKET
mixin Basket {
  
  // tir lliure
  int tirarCistellaTirLliure (bool encertat) {
    if (encertat) {
      return 2; // si encerta retorna 2 punts
    } else {
      return 0; // si falla retorna 0 punts
    }
    
  }
   
  // cistella dos punts 
   int tirarCistellaDeDosPunts (bool encertat){
     if(encertat){
       return 2; // si encerta retorna 2 punts
      } else {
       return 0; // si falla retorna 0 punts
     }
   }
  
  // triple
  int tirarCistellaDeTresPunts (bool encertat){
    if(encertat){
      return 3; // si encerta retorna 3 punts
      } else {
       return 0; // si falla retorna 0 punts
    }
  }
}
  //MIXIN FUTBOL
  
  mixin Futbol {
    
    // falta
    int picarFalta (bool encertat){
      if(encertat){
        return 1; // si encerta, gol de falta
      } else {
        return 0; // si falla, no hi ha gol, retorna 0
      }
    }
    
    //penal
    
    int picarPenal(bool encertat){
      if(encertat){
        return 1; // si encerta, gol de penal
      } else {
        return 0; // si falla, no hi ha gol, retorna 0
      }
    }
    
    
    
    
  
    
   
  
  
  
  
  
  
  
  
  
  
  }
  
  


