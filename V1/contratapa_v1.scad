$fn=30;
z_tapa = 0;
m_err = 0.2;
h = 40;
r_tor = 3.0/2; // diametro para tornillo (que pase de largo): 3.0

translate([2.5+m_err,2.5,z_tapa]) 
difference(){
    cube([80-5-m_err*2,55-5-m_err,2.5]); 
    translate([(75-m_err*2)/2,50-3,0])
    cylinder(h=h/4,r=r_tor);
    
    //LOGO
    translate([26,5,1.5]) 
    linear_extrude(1.25)    
    import("logo_tortoise_26mm.svg");    
    //__________

    //polaridad
    translate([42.5,41,1.5]) 
    scale([0.3,0.3,0.3])  
    linear_extrude(10)      
    import("polaridad.svg");    
    //__________
    
    //9V
    translate([49.1,36,1.5]) 
    linear_extrude(10)      
    #text("9 V",3.5);
    //____

    
    // muesca para agararrlo (parte hundida)
    translate([(75-m_err*2)/2,50-12,7]) 
    sphere(d=13);    
}

    //polaridad mas
    translate([46.2,44.70,1.0]) 
    scale([0.35,0.35,0.35])  
    #linear_extrude(4)      
    import("polaridad_mas.svg");    
    //__________


    //polaridad menos
    translate([60.7,45.8,1.5]) 
    scale([0.35,0.35,0.35])  
    linear_extrude(3.5)      
    import("polaridad_menos.svg");    
    //__________

// muesca para agararrlo (tapa)
translate([(75-m_err*2)/2-2,50-9,1.7]) 
cube([10,5,0.8]);

//senoidal
translate([35.5,15.5,1.25]) 
linear_extrude(1.25)    
#import("logo_tortoise_senoidal_26mm.svg");    
//_________

// trabitas tapa
for(i =[0:2]){
    translate([18.75 + i*18.75,0,z_tapa]) 
    cube([5,2.5,1.25]);
}


// patas tapa
for(i =[0:1]){
    translate([10,9 + i*37,z_tapa + 0.7]) 
    Patita();

    translate([70,9 + i*37,z_tapa + 0.7]) 
    Patita();
}

// Pata esferica
module Patita()
{
    difference(){
        sphere(d=10);
        translate([-5,-5,-10]) 
        cube(10);
    }    
}


