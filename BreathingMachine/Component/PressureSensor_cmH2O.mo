model PressureSensor_cmH2O "压力传感器_厘米水柱"
  parameter Modelica.Units.SI.Pressure p_local = 101325"局部压力";
  parameter Modelica.Units.SI.Acceleration g_local = 9.80665"局部重力加速度";
  parameter Modelica.Units.SI.Density d = 1000"密度";
  Modelica.Blocks.Interfaces.RealInput p 
    annotation(Placement(transformation(origin = {-100, -1.77636e-15}, 
    extent = {{-20, -20}, {20, 20}})));
  Modelica.Blocks.Interfaces.RealOutput y 
    annotation(Placement(transformation(origin = {90, -8.88178e-16}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Nonlinear.Limiter limiter(uMin = 0, uMax = 150) if false 
    annotation(Placement(transformation(origin = {36, 0}, 
    extent = {{-10, -10}, {10, 10}})));
  //   Modelica.Blocks.Interfaces.RealInput p_local 
  //     annotation (Placement(transformation(origin={-120,-24}, 
  // extent={{-20,-20},{20,20}})));
  annotation(Diagram(coordinateSystem(extent = {{-100, -100}, {100, 100}}, 
    grid = {2, 2})), Icon(coordinateSystem(extent = {{-80, -80}, {80, 80}}, 
    grid = {2, 2})), Protection(access = Access.packageDuplicate));
equation
  // y=limiter.y;
  // limiter.u=(p-101325)/d*g_local;
  y = (p - p_local) / d * g_local;
end PressureSensor_cmH2O;