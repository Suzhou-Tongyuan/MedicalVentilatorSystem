model Ratio_O2 "氧气比例"
  Modelica.Blocks.Interfaces.RealInput v_O2 
    annotation (Placement(transformation(origin={-100,40}, 
extent={{-20,-20},{20,20}})));
  Modelica.Blocks.Interfaces.RealOutput R_O2 
    annotation (Placement(transformation(origin={90,0}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Interfaces.RealInput v_Mix 
    annotation (Placement(transformation(origin={-100,-40}, 
extent={{-20,-20},{20,20}})));
  annotation(Icon(coordinateSystem(extent={{-80,-80},{80,80}}, 
grid={2,2})),Diagram(coordinateSystem(extent={{-100,-100},{100,100}}, 
grid={2,2})),Protection(access=Access.packageDuplicate));
equation
R_O2=(v_O2+(v_Mix-v_O2)*0.21)/v_Mix*100;
end Ratio_O2;