model SimpleCheckValve "简单止回阀"
  package Medium = TYGasMedia.MediaTypes.Air annotation(Protection(access = Access.packageDuplicate));
  //参数
  parameter Modelica.Units.SI.AbsolutePressure dp_nom = 1e5 "额定压降";
  parameter Modelica.Units.SI.MassFlowRate m_flow_nom = 100 "额定流量";
  final parameter Real k(unit = "kg/(s.Pa)") = m_flow_nom / dp_nom "流量系数";
  //变量
  Boolean open "阀门开启";
  Real u "阀门相对开度";
  Modelica.Units.SI.Pressure dp "压差";
  Modelica.Units.SI.MassFlowRate m_flow "质量流量";
  TYPneumatics.Interfaces.FluidInterfaces.GasPorts.GasPort_A port_a(
  redeclare package GasType = Medium) 
    annotation(
    Placement(transformation(origin = {-100.0, 0.0}, 
    extent = {{-10.0, -10.0}, {10.0, 10.0}})));
  TYPneumatics.Interfaces.FluidInterfaces.GasPorts.GasPort_B port_b(
  redeclare package GasType = Medium) 
    annotation(
    Placement(transformation(origin = {100.0, 0.0}, 
    extent = {{-10.0, -10.0}, {10.0, 10.0}})));
equation
  //质量守恒
  port_a.m_flow + port_b.m_flow = 0;
  m_flow = port_a.m_flow;
  //动量守恒
  dp = port_a.p - port_b.p;
  open = noEvent(dp > 0);
  if open then
    u = 1;
  else
    u = Modelica.Constants.eps;
  end if;
  m_flow = u * k * dp;
  //接口方程
  port_a.T = port_b.T;
  port_a.H_flow + port_b.H_flow = 0;
  annotation(Icon(coordinateSystem(extent={{-100,-100},{100,100}}, 
grid={2,2}),graphics = {Ellipse(origin={0,0}, 
fillColor=DynamicSelect({255, 255, 255}, {ColorR, ColorG, ColorB}), 
fillPattern=FillPattern.Solid, 
lineThickness=5, 
extent={{-45,-45},{45,45}}), Line(origin={-82,0}, 
points={{16,0},{-16,0}}, 
color={28,193,208}, 
thickness=3), Line(origin={71,0}, 
points={{-23,0},{23,0}}, 
color={28,193,208}, 
thickness=3), Line(origin={-70,20}, 
points={{-10,0},{10,0}}, 
thickness=2, 
arrow={Arrow.None,Arrow.Filled}, 
arrowSize=10), Line(origin={70,20}, 
points={{-10,0},{10,0}}, 
thickness=2, 
arrow={Arrow.None,Arrow.Filled}, 
arrowSize=10), Line(origin={-33,3}, 
points={{33,67},{-33,-3},{33,-67}}, 
thickness=3), Text(origin={0,-77}, 
fillColor={215,215,215}, 
fillPattern=FillPattern.HorizontalCylinder, 
extent={{-80,15},{80,-15}}, 
textString="%name", 
textStyle={TextStyle.None})}), 
    Protection(access = Access.packageDuplicate));
end SimpleCheckValve;