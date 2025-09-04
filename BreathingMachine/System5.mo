model System5"浓度控制+流量控制"
  annotation(Diagram(coordinateSystem(extent={{-100,-100},{100,100}}, 
grid={2,2})),Protection(access=Access.packageDuplicate));
  TYPneumatics.Auxiliaries.GasVolume3ports gasVolume3ports(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,pin(start=1.01325e5),V=0.0001) 
    annotation (Placement(transformation(origin={-44,10}, 
extent={{-10,10},{10,-10}})));
  TYPneumatics.Sensors.PressureSensor pressureSensor(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect) 
    annotation (Placement(transformation(origin={66,-20}, 
extent={{-10,10},{10,-10}})));
  Component.PressureSensor_cmH2O pressureSensor_cmH2O 
    annotation (Placement(transformation(origin={43,-48}, 
extent={{8,8},{-8,-8}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue 
    annotation (Placement(transformation(origin={19,-48}, 
extent={{10,10},{-10,-10}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue3 
    annotation (Placement(transformation(origin={-64,28.2}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Sources.PressureSource pressureSource(redeclare model GasType = TYGasMedia.MediaTypes.Air,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,constantPressure=2.4e5) 
    annotation (Placement(transformation(origin={-160,36}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Sources.PressureSource pressureSource2(redeclare model GasType = TYGasMedia.MediaTypes.Air,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,constantPressure=1.01325e5) 
    annotation (Placement(transformation(origin={-160,10}, 
extent={{-10,-10},{10,10}})));
  Component.Valve valve 
    annotation (Placement(transformation(origin={-128,36}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Valves.FlowControlValves.VarThrottleValvebaseISO_6358 varThrottleValvebaseISO_6358_1(scmax=3e-7,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect) 
    annotation (Placement(transformation(origin={-128,10}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Sources.PressureSource pressureSource1(redeclare model GasType = TYGasMedia.MediaTypes.Air,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,constantPressure=1.01325e5) 
    annotation (Placement(transformation(origin={-38,-68}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Auxiliaries.GasVolume2ports gasVolume2ports(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,pin(start=100000),V=0.0001) 
    annotation (Placement(transformation(origin={84,-48}, 
extent={{-10,-10},{10,10}}, 
rotation=-90)));
  TYPneumatics.Valves.FlowControlValves.VarThrottleValvebaseISO_6358 varThrottleValvebaseISO_6358_2(scmax=1.10e-7,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect) 
    annotation (Placement(transformation(origin={46,-68}, 
extent={{-10,-10},{10,10}})));
  TYPneumatics.Compressors.SimplifedCompressor simplifedCompressor(redeclare model GasType = TYGasMedia.MediaTypes.Air,redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,displ=7e-6) 
    annotation (Placement(transformation(origin={43,10}, 
extent={{10,-10},{-10,10}}, 
rotation=-90)));
  Modelica.Mechanics.Rotational.Sources.Speed speed 
    annotation (Placement(transformation(origin={-29,-38}, 
extent={{-10,-10},{10,10}})));
  BreathingMachine.Component.VolumeFlowRateSensor volumeFlowRateSensor(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,usedelay=false,T=1) 
    annotation (Placement(transformation(origin={-8,10}, 
extent={{-5,5},{5,-5}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue2 
    annotation (Placement(transformation(origin={18,4}, 
extent={{-10,-10},{10,10}})));
  BreathingMachine.Component.VolumeFlowRateSensor volumeFlowRateSensor1(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect) 
    annotation (Placement(transformation(origin={-88,10}, 
extent={{-5,-5},{5,5}})));
  BreathingMachine.Component.VolumeFlowRateSensor volumeFlowRateSensor2(redeclare model GasMedium = TYGasMedia.MediaProperties.Perfect.Perfect,usedelay=false,T=0.01) 
    annotation (Placement(transformation(origin={-88,36}, 
extent={{-5,-5},{5,5}})));
  Modelica.Blocks.Continuous.PID PID1(initType=Modelica.Blocks.Types.Init.NoInit,k=18.3,Ti=0.012,Td=0.023) 
    annotation (Placement(transformation(origin={-62,-20}, 
extent={{10,-10},{-10,10}})));
  Modelica.Blocks.Math.Feedback feedback 
    annotation (Placement(transformation(origin={-29,-20}, 
extent={{10,10},{-10,-10}})));
  Modelica.Blocks.Sources.RealExpression realExpression1(y=150) 
    annotation (Placement(transformation(origin={28,-20}, 
extent={{10,-10},{-10,10}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue4 
    annotation (Placement(transformation(origin={-53,49.8}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Continuous.PID PID2(initType=Modelica.Blocks.Types.Init.NoInit, k=1.54,Ti=0.13,Td=0.02) 
    annotation (Placement(transformation(origin={-52,89.8}, 
extent={{10,-10},{-10,10}})));
  Modelica.Blocks.Math.Feedback feedback1 
    annotation (Placement(transformation(origin={-19,89.8}, 
extent={{10,-10},{-10,10}})));
  Modelica.Blocks.Sources.RealExpression realExpression2(y=50) 
    annotation (Placement(transformation(origin={60,89.8}, 
extent={{10,-10},{-10,10}})));
  Component.Ratio_O2 ratio_O2_1 
    annotation (Placement(transformation(origin={3,54}, 
extent={{-8,-8},{8,8}})));
  Modelica.Blocks.Interaction.Show.RealValue realValue5 
    annotation (Placement(transformation(origin={43,54}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Step step1(offset=120,startTime=100,height=30) 
    annotation (Placement(transformation(origin={4,-20}, 
extent={{10,-10},{-10,10}})));
  Modelica.Blocks.Sources.RealExpression realExpression3(y=0.8) 
    annotation (Placement(transformation(origin={-146,-4}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.RealExpression realExpression4(y=0.8) 
    annotation (Placement(transformation(origin={22,-85.1}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Step step2(offset=40,startTime=100,height=20) 
    annotation (Placement(transformation(origin={24.5,89.8}, 
extent={{10,-10},{-10,10}})));
  equation
  connect(volumeFlowRateSensor2.portB, gasVolume3ports.port_C) 
  annotation(Line(origin={-67,44.2}, 
points={{-16,-8.2},{23,-8.2},{23,-26.2}}, 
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
points={{0,-4.2},{13,-4.2},{13,-26.2}}, 
color={28,193,208}));
  connect(pressureSensor.pMeasured, pressureSensor_cmH2O.p) 
  annotation(Line(origin={45,-25}, 
points={{21,-3.2},{21,-23},{8,-23}}, 
color={0,0,127}));
  connect(pressureSensor_cmH2O.y, realValue.numberPort) 
  annotation(Line(origin={96,-32}, 
points={{-62,-16},{-65.5,-16}}, 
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
  annotation(Line(origin={-145,36}, 
points={{7,0},{-7,0}}, 
color={28,193,208}));
  connect(varThrottleValvebaseISO_6358_1.port_A, pressureSource2.port_B) 
  annotation(Line(origin={-145,10}, 
points={{7,0},{-7,0}}, 
color={28,193,208}));
  connect(realExpression3.y, varThrottleValvebaseISO_6358_1.u) 
  annotation(Line(origin={-139,-12}, 
points={{4,8},{8,8},{8,16.6}}, 
color={0,0,127}));
  connect(valve.port_B, volumeFlowRateSensor2.portA) 
  annotation(Line(origin={-116,36.2}, 
points={{-2,-0.2},{22.875,-0.2}}, 
color={28,193,208}));
  connect(varThrottleValvebaseISO_6358_1.port_B, volumeFlowRateSensor1.portA) 
  annotation(Line(origin={-116,10.2}, 
points={{-2,-0.2},{22.875,-0.2},{22.875,-0.2}}, 
color={28,193,208}));
  connect(realExpression4.y, varThrottleValvebaseISO_6358_2.u) 
  annotation(Line(origin={35,-70.55}, 
points={{-2,-14.55},{8,-14.55},{8,-2.85}}, 
color={0,0,127}));
  connect(varThrottleValvebaseISO_6358_2.port_B, gasVolume2ports.port_B) 
  annotation(Line(origin={113,-52.8}, 
points={{-57,-15.2},{-29,-15.2},{-29,-3.2}}, 
color={28,193,208}));
  connect(pressureSource1.port_B, varThrottleValvebaseISO_6358_2.port_A) 
  annotation(Line(origin={-22,-41.45}, 
points={{-8,-26.55},{58,-26.55}}, 
color={28,193,208}));
  connect(simplifedCompressor.port_B, gasVolume2ports.port_A) 
  annotation(Line(origin={51,-28.55}, 
points={{2,38.55},{33,38.55},{33,-11.45}}, 
color={28,193,208}));
  connect(speed.flange, simplifedCompressor.flange_a) 
  annotation(Line(origin={35,-5}, 
points={{-54,-33},{8,-33},{8,5}}, 
color={0,0,0}));
  connect(PID1.y, speed.w_ref) 
  annotation(Line(origin={-51,-44}, 
points={{-22,24},{-29,24},{-29,6},{10,6}}, 
color={0,0,127}));
  connect(volumeFlowRateSensor.y, realValue2.numberPort) 
  annotation(Line(origin={0,29}, 
points={{-8,-24.125},{6.5,-24.125},{6.5,-25}}, 
color={0,0,127}));
  connect(feedback.u1, step1.y) 
  annotation(Line(origin={-29,-20}, 
points={{8,0},{22,0},{22,-3.55271e-15}}, 
color={0,0,127}));
  connect(feedback.y, PID1.u) 
  annotation(Line(origin={-14,-20}, 
points={{-24,0},{-36,0}}, 
color={0,0,127}));
  connect(volumeFlowRateSensor2.y, realValue4.numberPort) 
  annotation(Line(origin={-58,94.7375}, 
points={{-30,-53.6125},{-30,-44.9375},{-6.5,-44.9375}}, 
color={0,0,127}),__MWORKS(BlockSystem(NamedSignal)));
  connect(feedback1.u1, step2.y) 
  annotation(Line(origin={-19,89.8}, 
points={{8,0},{32.5,0}}, 
color={0,0,127}));
  connect(feedback1.y, PID2.u) 
  annotation(Line(origin={-4,89.8}, 
points={{-24,0},{-36,0}}, 
color={0,0,127}));
  connect(ratio_O2_1.R_O2, feedback1.u2) 
  annotation(Line(origin={61,69.8}, 
points={{-49,-15.8},{-40,-15.8},{-40,0},{-80,0},{-80,12}}, 
color={0,0,127}));
  connect(PID2.y, valve.s_ref) 
  annotation(Line(origin={-75,117.5375}, 
points={{12,-27.7375},{-53,-27.7375},{-53,-71.5375}}, 
color={0,0,127}));
  connect(ratio_O2_1.v_Mix, volumeFlowRateSensor.y) 
  annotation(Line(origin={-2,99.5375}, 
points={{-5,-49.5375},{-26,-49.5375},{-26,-94.6625},{-6,-94.6625}}, 
color={0,0,127}),__MWORKS(BlockSystem(NamedSignal)));
  connect(volumeFlowRateSensor2.y, ratio_O2_1.v_O2) 
  annotation(Line(origin={-30,96.5375}, 
points={{-58,-55.4125},{-58,-38.5375},{23,-38.5375}}, 
color={0,0,127}),__MWORKS(BlockSystem(NamedSignal)));
  connect(ratio_O2_1.R_O2, realValue5.numberPort) 
  annotation(Line(origin={36,53.8}, 
points={{-24,0.2},{-4.5,0.2}}, 
color={0,0,127}),__MWORKS(BlockSystem(NamedSignal)));
  connect(feedback.u2, volumeFlowRateSensor.y) 
  annotation(Line(origin={-18,-4}, 
points={{-11,-8},{-11,-2},{10,-2},{10,8.875}}, 
color={0,0,127}));

end System5;