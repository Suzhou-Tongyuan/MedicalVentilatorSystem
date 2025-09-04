model VolumeFlowRateSensor "体积流量传感器"
  extends Modelica.Icons.RoundSensor;
  parameter Boolean usedelay = false"是否考虑延迟";
  parameter SI.Time T = 1 "延迟时间";
  extends Modelica.Icons.RoundSensor;
  replaceable model GasType = TYGasMedia.MediaTypes.Air 
    constrainedby TYGasMedia.MediaTypes.Gas "气体种类选择" 
    annotation(Dialog(group = "介质选择"), choicesAllMatching = true, Protection(access = Access.packageDuplicate));
  replaceable model GasMedium = TYGasMedia.MediaProperties.Semi_Perfect.Semi_Perfect 
    constrainedby TYGasMedia.Interfaces.BaseGas(r = GasType.r, 
    MM = GasType.MM, 
    cp_coeff = GasType.cp_coeff, 
    Tlimit_cp = GasType.Tlimit_cp, 
    lam_coeff = GasType.lam_coeff, 
    Tlimit_lam = GasType.Tlimit_lam, 
    mu_coeff = GasType.mu_coeff, 
    Tlimit_mu = GasType.Tlimit_mu, 
    diag_p_sat = GasType.diag_p_sat) "气体模型选择" 
    annotation(Dialog(group = "介质选择"), choicesAllMatching = true, Protection(access = Access.packageDuplicate));

  TYPneumatics.Interfaces.FluidInterfaces.GasPorts.GasPort_A portA(replaceable model GasType = GasType, replaceable model GasMedium = GasMedium) 
    annotation(Placement(transformation(origin = {-82, 0}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.RealOutput y 
    annotation(Placement(transformation(origin = {2.22045e-16, 82}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 90)));
  TYPneumatics.Auxiliaries.GasProperty gasProperty(replaceable model GasType = GasType, replaceable model GasMedium = GasMedium) 
    annotation(Placement(transformation(origin = {-8.88178e-16, 24}, 
    extent = {{-39, -34}, {39, 34}})));
  TYPneumatics.Interfaces.FluidInterfaces.GasPorts.GasPort_B portB(replaceable model GasType = GasType, replaceable model GasMedium = GasMedium) 
    annotation(Placement(transformation(origin = {80, 2.22045e-16}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Nonlinear.FixedDelay fixedDelay(delayTime = T) if usedelay 
    annotation(Placement(transformation(origin = {42, 44}, 
    extent = {{-10, -10}, {10, 10}})));
  annotation(Icon(coordinateSystem(extent = {{-80, -80}, {80, 80}}, 
    preserveAspectRatio = true, 
    grid = {2, 2})), Diagram(coordinateSystem(extent = {{-100, -100}, {100, 100}}, 
    grid = {2, 2})), Protection(access = Access.packageDuplicate));
equation
  // portA.m_flow + portB.m_flow = 0;
  //  portA.H_flow + portB.H_flow=0;
  //  portA.T = portB.T;
  //  portA.p=portB.p;
  if usedelay then
    fixedDelay.u = portA.m_flow / gasProperty.rho * 1000 * 60;
  else
    y = portA.m_flow / gasProperty.rho * 1000 * 60;
  end if;
  connect(gasProperty.port_A, portA) 
    annotation(Line(origin = {-19, -37}, 
    points = {{19, 37.2}, {-63, 37.2}, {-63, 37}}, 
    color = {28, 193, 208}));
  connect(portA, portB) 
    annotation(Line(origin = {0, 0}, 
    points = {{-100, 0}, {100, 0}}, 
    color = {28, 193, 208}));

  connect(fixedDelay.y, y) 
    annotation(Line(origin = {28, 63}, 
    points = {{25, -19}, {28, -19}, {28, -5}, {-28, -5}, {-28, 19}}, 
    color = {0, 0, 127}));

end VolumeFlowRateSensor;