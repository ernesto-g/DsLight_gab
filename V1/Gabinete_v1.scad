$fn=30;
h = 24;
r_tor = 2.7/2; // diametro para tornillo: 2.7

module cuerpo() {
    
    difference(){
        cube([80,55,h]);

        translate([2.5,2.5,0])
            cube([80-5,55-5,h]);    
        
        // resto los agujeros
        translate([3,3,0])
        cylinder(h=h/4,r=r_tor);    
        translate([77,3,0])
        cylinder(h=h/4,r=r_tor);      
        translate([3,52,0])
        cylinder(h=h/4,r=r_tor);    
        translate([77,52,0])
        cylinder(h=h/4,r=r_tor);  

        // resto agujeros para trabita de tapa
        for(i =[0:2]){
            translate([18.55 + i*18.75 - 0.15,0,h-2.55]) 
            #cube([5.55,2.5,1.5]);
       }
       
       // resto agujero de plug de alimentacion
       translate([59,58,h-11]) 
       rotate([90,0,0])
       cylinder(h=h/4,r=4);

    };



    // Columnas menos agujeros
    for(i =[0:1]){
        difference(){
            translate([3+(i*74),3,0])
            cylinder(h=h/4,r=3);

            translate([3+(i*74),3,0])
            cylinder(h=h/4,r=r_tor);
        };
    };

    for(i =[0:1]){
        difference(){
            translate([3+(i*74),52,0])
            cylinder(h=h/4,r=3);

            translate([3+(i*74),52,0])
            cylinder(h=h/4,r=r_tor);
        };
    };

    // soporte de bateria
    translate([2.5,30,2.5])
    cube([45,2.5,18.8]); // tenia 24

    difference(){
        translate([2.5,0,2.5]) // gane 1mm
        cube([45,30,1.5]); // gane 1mm

        translate([3,3,0])
        cylinder(h=h/4,r=r_tor);
    }
    // tapa transversal de bateria par que no se salga
    translate([58,2.5,2.5])
    cube([2.5,28,18.8]);

    // agujero para tornillo tapa
    translate([35,55-2.5-6,h-2.5-6.0])
    difference(){
        cube([10,6,h/4]);
        translate([5,3,0]) 
        cylinder(h=h/4,r=r_tor);
    }

}




// FRENTE
h_frente = 2;
diametro_pulsador=6;
module frente()
{
    
    difference(){
        color("#F00000")
        translate([53.9,30,-7+h_frente]) 
        cylinder(7,r=5);
        
        translate([53.9,30,-7+h_frente+1]) 
        cylinder(7,r=4);
        
        translate([53.9,30,-7+h_frente]) 
        cylinder(7,r=1);        
        
    }
    
    difference(){
        color("#F00000")
        cube([80,55,h_frente]);
                
        
        // Agujero led
        //translate([74+0.2,39.25,-1]) 
        //cylinder(h_frente+2,r=2);
        //______________
        
        //calado pulsadores
        for(i =[0:3]){
            translate([68.25+0.1 - i*12,5.5+0.5,-5]) 
            cube([7-0.1,7,10]);
            
            //translate([68.25+0.1 - i*12,22.5+0.5,-5]) 
            //cube([7-0.1,7,10]);
        }
        //__________________
        
        //calado de pote mas micro        
        //translate([14.75-0.35,3.5,-5]) 
        //cube([11,25,10]);
        translate([14.75-0.35,3.5+0.5,-5]) 
        cube([11,25-0.5,10]);        
        //_________________________
        
        //calado de llave
        translate([16.25,48.25-0.25,-5]) 
        cube([9.1,5-0.2,10]);
        
        rotate([0,180,0])
        translate([-24.0,45,-1]) // lo hundo 1
        linear_extrude(2)
        import("on.svg"); 
        
        rotate([0,180,0])
        translate([-19.5,45,-1]) // lo hundo 1
        linear_extrude(2)
        import("off.svg"); 
        //_________________________
        
        //calado jack audio out
        translate([27.5,42-0.2,-5]) 
        cube([12.5,13+0.2,10]);        
        //_________________________
       
        //calado jack sync
        translate([47.5+13,42-0.2,-5]) 
        #cube([12.4,13+0.2,10]);        
        //_________________________
        
        
        // textos numeros 1-4
        //rotate([0,180,0])
        //translate([-73.2,31,-1]) // lo hundo 1
        //linear_extrude(2)
        //import("iconos_numeros.svg"); 
       
        // iconos abajo
        rotate([0,180,0])
        translate([-76,15,-1]) // lo hundo 1
        linear_extrude(2)
        scale([0.5,0.5,0.5])        
        import("sine.svg"); 

        rotate([0,180,0])
        translate([-64.5,15,-1]) // lo hundo 1
        linear_extrude(2)
        scale([0.4,0.4,0.4])        
        import("scale.svg"); 
        
        rotate([0,180,0])
        translate([-51.3,15,-1]) // lo hundo 1
        linear_extrude(2)
        scale([1.5,1.5,1.5])        
        import("root_note.svg");   
  
        rotate([0,180,0])
        translate([-39.5,15,-1]) // lo hundo 1
        linear_extrude(2)
        scale([0.55,0.55,0.55])        
        import("sun.svg");  
        //____________
        
        // iconos arriba
        rotate([0,180,0])
        translate([-35.9,38-1,-1]) // lo hundo 1
        linear_extrude(2)
        import("auris.svg"); 
        
        rotate([0,180,0])
        translate([-70.3,35-1,-1]) // lo hundo 1
        linear_extrude(2)
        scale(0.06)
        import("lamp.svg");         
        
        rotate([0,180,0])
        translate([-35,30,-1]) // lo hundo 1
        linear_extrude(2)
        scale([1.005,1.02,1.01])        
        import("logo_ds_light_cavidad.svg");        
        
        //rotate([0,180,0])
        //translate([-53.75-3.25,38-0.25,-1]) // lo hundo 1
        //linear_extrude(2)
        //import("sync_in.svg"); 
        
        //rotate([0,180,0])
        //translate([-67.25-3.25,38-0.25,-1]) // lo hundo 1
        //linear_extrude(2)
        //import("sync_out.svg"); 
        //____________    
      
        //agujeros esquinas
        translate([3,3,-1])
        cylinder(20,r=(3/2));
        
        translate([3+ 74,3,-1])
        cylinder(20,r=(3/2));        

        translate([3,3+49,-1])
        cylinder(20,r=(3/2));

        translate([3+ 74,3+49,-1])
        cylinder(20,r=(3/2));
        //__________________
        
        // calado LOGO    
        //rotate([0,180,0])        
        //translate([-28.5,31,-1]) // lo hundo 1
        //scale([1.025,1.025,1.025]) //2.5% mas grande
        //linear_extrude(2)
        //import("logo_calado.svg");         
        //_______      
      
        // cala atras para soldaduras
        translate([16.25,40.5,1.2]) 
        cube([9.1,7,2]);

        translate([5.5,48,1.2]) 
        cube([9,5,2]);
        //_________________________
        
        
        //calado LDR
        translate([53.9,30,-7+h_frente+1]) 
        cylinder(7,r=4);
    
        
    } // FIN DIFFERENCE

  
  
    
}

module logo()
{
    rotate([0,180,0])
    translate([-35,30,0]) // lo hundo 1
    linear_extrude(1)
    scale([1,1,1])        
    import("logo_ds_light.svg");
}


module capsula_led2(){
    
    difference(){
        cylinder(h=15,r=9/2);        
        translate([0,0,-1])
        cylinder(h=18,r=6.5/2);
    }
    
    translate([0,0,10.5])
    difference(){
        cylinder(h=2,r=9/2);        
        cylinder(h=11,r=5.2/2);        
    }
    
    translate([0,0,4.5])
    difference(){
        cylinder(h=2,r=9/2);        
        cylinder(h=11,r=5/2);        
    }
    
    translate([-2.75,-3.3,0])
    #cube([5.5,1.5,2]);
}

module capsula_led(flagConPalitos){
    
    

    if(flagConPalitos)
    {
        difference(){
            capsula_led2();
            translate([-4.5,0,0])
            cube([9,9/2,20]);
        }
    
        //palitos
        translate([-3.9,1,3])
        rotate([90,0,0])
        cylinder(h=1,r=0.35);

        translate([3.9,1,3])
        rotate([90,0,0])
        cylinder(h=1,r=0.35);

        translate([-3.9,1,10])
        rotate([90,0,0])
        cylinder(h=1,r=0.35);

        translate([3.9,1,10])
        rotate([90,0,0])
        cylinder(h=1,r=0.35);        
    }
    else
    {
        difference(){
            difference(){
                capsula_led2();
                translate([-4.5,0,0])
                cube([9,9/2,20]);
            }

            //agujeros
            /*
            translate([-3.9,0,3])
            rotate([90,0,0])
            #cylinder(h=1,r=0.4);

            translate([3.9,0,3])
            rotate([90,0,0])
            #cylinder(h=1,r=0.4);

            translate([-3.9,0,10])
            rotate([90,0,0])
            #cylinder(h=1,r=0.4);

            translate([3.9,0,10])
            rotate([90,0,0])
            #cylinder(h=1,r=0.4);                
            */
        }
    }
  
}



// Frente
//translate([0,0,-10])
frente();

//Logo
//translate([0,0,-10])
//logo();

//Cuerpo
//cuerpo();


//capsula_led(true);
//capsula_led(false);