model Valve "比例阀"
  parameter Real k = 0.7 "比例系数";
  annotation(Diagram(coordinateSystem(extent = {{-100, -100}, {100, 100}}, 
    grid = {2, 2})), Protection(access = Access.packageDuplicate), Icon(coordinateSystem(extent = {{-100, -100}, {100, 100}}, 
    grid = {2, 2}), graphics = {Line(origin = {0, 26}, 
    points = {{0, 26}, {0, -26}}), Rectangle(origin = {0, 56}, 
    fillPattern = FillPattern.Solid, 
    extent = {{-20, 4}, {20, -4}}), Polygon(origin = {0, 0}, 
    fillColor = {255, 255, 255}, 
    fillPattern = FillPattern.Solid, 
    points = {{-100, 50}, {100, -50}, {100, 50}, {0, 0}, {-100, -50}, {-100, 50}}), Polygon(origin = {0, 0}, 
    lineColor = {255, 255, 255}, 
    fillColor = {0, 255, 0}, 
    fillPattern = FillPattern.Solid, 
    points = DynamicSelect({{-100, 0}, {100, 0}, {100, 0}, {0, 0}, {-100, 0}, {
    -100, 0}}, {{-100, 50 * opening_actual}, {-100, 50 * opening_actual}, {100, -50 * 
    opening}, {100, 50 * opening_actual}, {0, 0}, {-100, -50 * opening_actual}, {-100, 50 * 
    opening}})), Polygon(origin = {0, 0}, 
    points = {{-100, 50}, {100, -50}, {100, 50}, {0, 0}, {-100, -50}, {-100, 50}}), Ellipse(visible = false, 
    origin = {0, 54}, 
    lineColor = {0, 0, 127}, 
    fillColor = {255, 255, 255}, 
    fillPattern = FillPattern.Solid, 
    extent = {{-40, 40}, {40, -40}}), Line(visible = false, 
    origin = {0, 44}, 
    points = {{-20, -19}, {-20, 19}, {0, -3}, {20, 19}, {20, -19}}, 
    thickness = 0.5)}));
  TYPneumaticComponents.SlideValveSpool.SpecificOrificeSpool specificOrificeSpool(area_data = {{0, k * 0}, {90e-3, k * 0}, {100e-3, k * 1.57e-6}, {130e-3, k * 7.0e-6}, {150e-3, k * 12e-6}, {180e-3, k * 20e-6}, {190e-3, k * 23e-6}, {210, k * 23e-6}}, redeclare model GasType = TYGasMedia.MediaTypes.Air, redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect, InterfaceSwitchA = true, InterfaceSwitchB = true, useSupportT = false, xmax(displayUnit = "m")) 
    annotation(Placement(transformation(origin = {0, 52}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Mechanics.Translational.Sources.Position position 
    annotation(Placement(transformation(origin = {-41, 52}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.RealInput s_ref "Reference position of flange as input signal" 
    annotation(Placement(transformation(origin = {-1.77635e-15, 80}, 
    extent = {{-20, -20}, {20, 20}}, 
    rotation = -90)));
  Modelica.Mechanics.Translational.Sources.ConstantForce constantForce(useSupport = false, f_constant = 1) 
    annotation(Placement(transformation(origin = {41, 52}, 
    extent = {{10, 10}, {-10, -10}})));
  TYPneumatics.Interfaces.FluidInterfaces.GasPorts.GasPort_A port_A 
    annotation(Placement(transformation(origin = {-100, 0}, 
    extent = {{-10, -10}, {10, 10}})));
  TYPneumatics.Interfaces.FluidInterfaces.GasPorts.GasPort_B port_B 
    annotation(Placement(transformation(origin = {100, 0}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gain(k = 1 / 1000) 
    annotation(Placement(transformation(origin = {-82, 52}, 
    extent = {{-10, -10}, {10, 10}})));
equation
  connect(position.flange, specificOrificeSpool.flange_a) 
    annotation(Line(origin = {-22, 47}, 
    points = {{-9, 5}, {11.9103, 5}}, 
    color = {0, 127, 0}));
  connect(specificOrificeSpool.flange_b, constantForce.flange) 
    annotation(Line(origin = {13, 52}, 
    points = {{-2.78296, 0}, {18, 0}}, 
    color = {0, 127, 0}));
  connect(port_A, specificOrificeSpool.port_A) 
    annotation(Line(origin = {-53, 21}, 
    points = {{-47, -21}, {46, -21}, {46, 21}}, 
    color = {28, 193, 208}));
  connect(specificOrificeSpool.port_B, port_B) 
    annotation(Line(origin = {51, 21}, 
    points = {{-49, 21}, {-49, -21}, {49, -21}}, 
    color = {28, 193, 208}));
  connect(position.s_ref, gain.y) 
    annotation(Line(origin = {-62, 52}, 
    points = {{9, 0}, {-9, 0}}, 
    color = {0, 0, 127}));
  connect(gain.u, s_ref) 
    annotation(Line(origin = {-48, 76}, 
    points = {{-46, -24}, {-48, -24}, {-48, 4}, {48, 4}, {48, 24}}, 
    color = {0, 0, 127}));
end Valve;