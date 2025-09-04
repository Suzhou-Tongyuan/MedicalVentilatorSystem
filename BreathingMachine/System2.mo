model System2"压力控制"
  annotation(Diagram(coordinateSystem(extent={{-100,-100},{100,100}}, 
grid={2,2}),graphics = {Text(origin={172,127}, 
lineColor={0,0,0}, 
extent={{-25,13},{25,-13}}, 
textString="偏差对比", 
textStyle={TextStyle.None}, 
textColor={0,0,0}, 
horizontalAlignment=LinePattern.None)}),Protection(access=Access.packageDuplicate),experiment(Algorithm=Dassl,InlineIntegrator=false,InlineStepSize=false,NumberOfIntervals=500,StartTime=0,StopTime=10,Tolerance=0.0001));
  TYPneumatics.Auxiliaries.GasVolume3ports gasVolume3ports(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,pin(start=1.01325e5)) 
    annotation (Placement(transformation(origin={-44,10}, 
extent={{-10,10},{10,-10}})));
  TYPneumatics.Sensors.PressureSensor pressureSensor(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect) 
    annotation (Placement(transformation(origin={60,-17}, 
extent={{-10,10},{10,-10}})));
  Component.PressureSensor_cmH2O pressureSensor_cmH2O 
    annotation (Placement(transformation(origin={16,-42}, 
extent={{8,8},{-8,-8}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue 
    annotation (Placement(transformation(origin={-8,-42}, 
extent={{10,10},{-10,-10}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue1 
    annotation (Placement(transformation(origin={-64,94.2}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue3 
    annotation (Placement(transformation(origin={-64,28.2}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Sources.PressureSource pressureSource(redeclare model GasType = TYGasMedia.MediaTypes.Air,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,constantPressure=2.4e5) 
    annotation (Placement(transformation(origin={-160,76}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Constant const(k=150) 
    annotation (Placement(transformation(origin={-160,46}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Sources.PressureSource pressureSource2(redeclare model GasType = TYGasMedia.MediaTypes.Air,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,constantPressure=1.01325e5) 
    annotation (Placement(transformation(origin={-160,10}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Constant const1(k=0.8) 
    annotation (Placement(transformation(origin={-160,-20}, 
extent={{-10,-10},{10,10}})));
  Component.Valve valve 
    annotation (Placement(transformation(origin={-128,76}, 
extent={{-10,10},{10,-10}})));
  TYPneumatics.Valves.FlowControlValves.VarThrottleValvebaseISO_6358 varThrottleValvebaseISO_6358_1(scmax=3e-7,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect) 
    annotation (Placement(transformation(origin={-128,10}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Sources.PressureSource pressureSource1(redeclare model GasType = TYGasMedia.MediaTypes.Air,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,constantPressure=1.01325e5) 
    annotation (Placement(transformation(origin={-41,-81.45}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Auxiliaries.GasVolume2ports gasVolume2ports(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,pin(start=100000)) 
    annotation (Placement(transformation(origin={81,-61.45}, 
extent={{-10,-10},{10,10}}, 
rotation=-90)));
  Modelica.Blocks.Sources.Constant const2(k=0.8) 
    annotation (Placement(transformation(origin={11,-111.45}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Sensors.PressureSensor pressureSensor1(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect) 
    annotation (Placement(transformation(origin={65,-61.45}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Valves.FlowControlValves.VarThrottleValvebaseISO_6358 varThrottleValvebaseISO_6358_2(scmax=1.10e-7,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect) 
    annotation (Placement(transformation(origin={43,-81.45}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Compressors.SimplifedCompressor simplifedCompressor(redeclare model GasType = TYGasMedia.MediaTypes.Air,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,displ=7e-6) 
    annotation (Placement(transformation(origin={43,10}, 
extent={{10,-10},{-10,10}}, 
rotation=-90)));
  Modelica.Mechanics.Rotational.Sources.Speed speed 
    annotation (Placement(transformation(origin={-1,-17}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Feedback feedback 
    annotation (Placement(transformation(origin={-74,-17}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.RealExpression realExpression1(y=30) 
    annotation (Placement(transformation(origin={-107,-17}, 
extent={{-10,-10},{10,10}})));
  BreathingMachine.Component.VolumeFlowRateSensor volumeFlowRateSensor(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect) 
    annotation (Placement(transformation(origin={-8,10}, 
extent={{-5,-5},{5,5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue2 
    annotation (Placement(transformation(origin={16,37}, 
extent={{-10,-10},{10,10}})));
  BreathingMachine.Component.VolumeFlowRateSensor volumeFlowRateSensor1(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect) 
    annotation (Placement(transformation(origin={-88,10}, 
extent={{-5,-5},{5,5}})));
  BreathingMachine.Component.VolumeFlowRateSensor volumeFlowRateSensor2(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect) 
    annotation (Placement(transformation(origin={-88,76}, 
extent={{-5,-5},{5,5}})));
  Modelica.Blocks.Continuous.PID PID1(initType=Modelica.Blocks.Types.Init.NoInit,k=16,Ti=0.074,Td=0.066) 
    annotation (Placement(transformation(origin={-41,-17}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue4 
    annotation (Placement(transformation(origin={172,94.2}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Add add1(k2=-1) 
    annotation (Placement(transformation(origin={88,94.2}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Division division 
    annotation (Placement(transformation(origin={136,94.2}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.RealExpression realExpression2(y=pressureSensor_cmH2O.y) 
    annotation (Placement(transformation(origin={56,88.2}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.RealExpression realExpression3(y=realExpression1.y) 
    annotation (Placement(transformation(origin={56,100.2}, 
extent={{-10,-10},{10,10}})));
equation
  connect(volumeFlowRateSensor2.portB, gasVolume3ports.port_C) 
  annotation(Line(origin={-67,44.2}, 
points={{-16,31.8},{23,31.8},{23,-26.2}}, 
color={28,193,208}));
  connect(gasVolume3ports.port_B, volumeFlowRateSensor.portA) 
  annotation(Line(origin={-16,28.2}, 
points={{-20,-18.2},{2.875,-18.2},{2.875,-18.2}}, 
color={28,193,208}));
  connect(volumeFlowRateSensor.portB, simplifedCompressor.port_A) 
  annotation(Line(origin={19,10.2}, 
points={{-22,-0.2},{14,-0.2}}, 
color={28,193,208}));
  connect(simplifedCompressor.port_B, pressureSensor.port_A) 
  annotation(Line(origin={53,14.2}, 
points={{0,-4.2},{7,-4.2},{7,-23.2}}, 
color={28,193,208}));
  connect(pressureSensor.pMeasured, pressureSensor_cmH2O.p) 
  annotation(Line(origin={45,-25}, 
points={{15,-0.2},{15,-17},{-19,-17}}, 
color={0,0,127}));
  connect(pressureSensor_cmH2O.y, realValue.numberPort) 
  annotation(Line(origin={69,-26}, 
points={{-62,-16},{-65.5,-16}}, 
color={0,0,127}));
  connect(volumeFlowRateSensor2.y, realValue1.numberPort) 
  annotation(Line(origin={-81,88.2}, 
points={{-7,-7.075},{-7,6},{5.5,6}}, 
color={0,0,127}));
  connect(gasVolume3ports.port_A, volumeFlowRateSensor1.portB) 
  annotation(Line(origin={-65,10.2}, 
points={{13,-0.2},{-18,-0.2}}, 
color={28,193,208}));
  connect(volumeFlowRateSensor1.y, realValue3.numberPort) 
  annotation(Line(origin={-81,22.2}, 
points={{-7,-7.075},{-7,6},{5.5,6}}, 
color={0,0,127}));
  connect(valve.port_A, pressureSource.port_B) 
  annotation(Line(origin={-145,76}, 
points={{7,0},{-7,0}}, 
color={28,193,208}));
  connect(const.y, valve.s_ref) 
  annotation(Line(origin={-139,54}, 
points={{-10,-8},{11,-8},{11,12}}, 
color={0,0,127}));
  connect(varThrottleValvebaseISO_6358_1.port_A, pressureSource2.port_B) 
  annotation(Line(origin={-145,10}, 
points={{7,0},{-7,0}}, 
color={28,193,208}));
  connect(const1.y, varThrottleValvebaseISO_6358_1.u) 
  annotation(Line(origin={-139,-12}, 
points={{-10,-8},{8,-8},{8,16.6}}, 
color={0,0,127}));
  connect(valve.port_B, volumeFlowRateSensor2.portA) 
  annotation(Line(origin={-116,76.2}, 
points={{-2,-0.2},{22.875,-0.2}}, 
color={28,193,208}));
  connect(varThrottleValvebaseISO_6358_1.port_B, volumeFlowRateSensor1.portA) 
  annotation(Line(origin={-116,10.2}, 
points={{-2,-0.2},{22.875,-0.2},{22.875,-0.2}}, 
color={28,193,208}));
  connect(const2.y, varThrottleValvebaseISO_6358_2.u) 
  annotation(Line(origin={32,-103.45}, 
  points={{-10,-8},{8,-8},{8,16.6}}, 
  color={0,0,127}));
  connect(varThrottleValvebaseISO_6358_2.port_B, gasVolume2ports.port_B) 
  annotation(Line(origin={110,-66.25}, 
  points={{-57,-15.2},{-29,-15.2},{-29,-3.2}}, 
  color={28,193,208}));
  connect(pressureSensor1.port_A, gasVolume2ports.port_B) 
  annotation(Line(origin={54,-63.45}, 
  points={{11,-6},{11,-18},{27,-18},{27,-6}}, 
  color={28,193,208}));
  connect(pressureSource1.port_B, varThrottleValvebaseISO_6358_2.port_A) 
  annotation(Line(origin={-25,-74.35}, 
  points={{-8,-7.1},{58,-7.1}}, 
  color={28,193,208}));
  connect(simplifedCompressor.port_B, gasVolume2ports.port_A) 
  annotation(Line(origin={51,-28.55}, 
points={{2,38.55},{30,38.55},{30,-24.9}}, 
color={28,193,208}));
  connect(speed.flange, simplifedCompressor.flange_a) 
  annotation(Line(origin={35,-5}, 
points={{-26,-12},{8,-12},{8,5}}, 
color={0,0,0}));
  connect(PID1.y, speed.w_ref) 
  annotation(Line(origin={-27,-20}, 
points={{-3,3},{14,3}}, 
color={0,0,127}));
  connect(feedback.u1, realExpression1.y) 
  annotation(Line(origin={-74,-17}, 
points={{-8,0},{-22,0}}, 
color={0,0,127}));
  connect(feedback.y, PID1.u) 
  annotation(Line(origin={-59,-17}, 
points={{-6,0},{6,0}}, 
color={0,0,127}));
  connect(pressureSensor_cmH2O.y, feedback.u2) 
  annotation(Line(origin={-8.5,-81}, 
points={{15.5,39},{15.5,21},{-65.5,21},{-65.5,56}}, 
color={0,0,127}),__MWORKS(BlockSystem(NamedSignal)));
  connect(volumeFlowRateSensor.y, realValue2.numberPort) 
  annotation(Line(origin={0,29}, 
points={{-8,-13.875},{-8,8},{4.5,8}}, 
color={0,0,127}));
  connect(add1.y, division.u1) 
  annotation(Line(origin={112,97.2}, 
points={{-13,-3},{12,-3},{12,3}}, 
color={0,0,127}));
  connect(realExpression2.y, add1.u2) 
  annotation(Line(origin={72,88.2}, 
points={{-5,0},{4,0}}, 
color={0,0,127}));
  connect(division.y, realValue4.numberPort) 
  annotation(Line(origin={154,94.2}, 
points={{-7,0},{6.5,0}}, 
color={0,0,127}));
  connect(add1.u1, realExpression3.y) 
  annotation(Line(origin={72,100}, 
  points={{4,0.2},{-5,0.2}}, 
  color={0,0,127}));
  connect(realExpression3.y, division.u2) 
  annotation(Line(origin={96,94}, 
  points={{-29,6.2},{28,6.2},{28,-5.8}}, 
  color={0,0,127}));

end System2;