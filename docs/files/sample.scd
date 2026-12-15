<?xml version="1.0" encoding="UTF-8"?>
<SCL xmlns="http://www.iec.ch/61850/2003/SCL" xmlns:compas="https://www.lfenergy.org/compas/extension/v1" version="2007" revision="B" release="4">
  <Header id="sample" version="1.0.0" revision="" toolID="CoMPAS OpenSCD"/>
  <Substation name="S1" desc="Sample substation">
    <VoltageLevel name="E1" desc="110 kV" nomFreq="50" numPhases="3">
      <Voltage unit="V" multiplier="k">110</Voltage>
      <Bay name="Q01" desc="Feeder bay">
        <ConductingEquipment name="QA1" type="CBR" desc="Circuit breaker">
          <LNode iedName="IED1" ldInst="CTRL" prefix="" lnClass="XCBR" lnInst="1"/>
          <LNode iedName="IED1" ldInst="CTRL" prefix="" lnClass="CSWI" lnInst="1"/>
          <Terminal name="T1" connectivityNode="S1/E1/Q01/L1" substationName="S1" voltageLevelName="E1" bayName="Q01" cNodeName="L1"/>
        </ConductingEquipment>
        <ConductingEquipment name="QB1" type="DIS" desc="Busbar disconnector">
          <Terminal name="T1" connectivityNode="S1/E1/Q01/L1" substationName="S1" voltageLevelName="E1" bayName="Q01" cNodeName="L1"/>
        </ConductingEquipment>
        <ConnectivityNode name="L1" pathName="S1/E1/Q01/L1"/>
      </Bay>
    </VoltageLevel>
  </Substation>
  <Communication>
    <SubNetwork name="StationBus" type="8-MMS">
      <BitRate unit="b/s" multiplier="M">100</BitRate>
      <ConnectedAP iedName="IED1" apName="AP1">
        <Address>
          <P type="IP">192.168.1.10</P>
          <P type="IP-SUBNET">255.255.255.0</P>
          <P type="IP-GATEWAY">192.168.1.1</P>
          <P type="OSI-AP-Title">1,3,9999,23</P>
          <P type="OSI-AE-Qualifier">23</P>
          <P type="OSI-PSEL">00000001</P>
          <P type="OSI-SSEL">0001</P>
          <P type="OSI-TSEL">0001</P>
        </Address>
        <GSE ldInst="CTRL" cbName="GCB_Status">
          <Address>
            <P type="MAC-Address">01-0C-CD-01-00-01</P>
            <P type="APPID">0001</P>
            <P type="VLAN-ID">000</P>
            <P type="VLAN-PRIORITY">4</P>
          </Address>
          <MinTime unit="s" multiplier="m">10</MinTime>
          <MaxTime unit="s" multiplier="m">2000</MaxTime>
        </GSE>
      </ConnectedAP>
    </SubNetwork>
  </Communication>
  <IED name="IED1" desc="Bay controller Q01" manufacturer="Example" type="BCU" configVersion="1.0" originalSclVersion="2007" originalSclRevision="B" originalSclRelease="4">
    <Services>
      <DynAssociation/>
      <GetDirectory/>
      <GetDataObjectDefinition/>
      <DataObjectDirectory/>
      <GetDataSetValue/>
      <DataSetDirectory/>
      <ConfDataSet max="10" maxAttributes="100"/>
      <ReadWrite/>
      <ConfReportControl max="10"/>
      <GetCBValues/>
      <GSESettings cbName="Conf" datSet="Conf" appID="Conf"/>
      <GOOSE max="5"/>
      <ConfLNs fixPrefix="true" fixLnInst="true"/>
    </Services>
    <AccessPoint name="AP1">
      <Server>
        <Authentication none="true"/>
        <LDevice inst="CTRL" desc="Control">
          <LN0 lnClass="LLN0" inst="" lnType="LLN0_0">
            <DataSet name="StatusGoose" desc="Breaker position for interlocking">
              <FCDA ldInst="CTRL" prefix="" lnClass="XCBR" lnInst="1" doName="Pos" daName="stVal" fc="ST"/>
              <FCDA ldInst="CTRL" prefix="" lnClass="XCBR" lnInst="1" doName="Pos" daName="q" fc="ST"/>
            </DataSet>
            <DOI name="Mod">
              <DAI name="ctlModel">
                <Val>status-only</Val>
              </DAI>
            </DOI>
            <GSEControl name="GCB_Status" datSet="StatusGoose" confRev="1" appID="IED1CTRL/LLN0.GCB_Status" type="GOOSE"/>
          </LN0>
          <LN prefix="" lnClass="LPHD" inst="1" lnType="LPHD_0"/>
          <LN prefix="" lnClass="XCBR" inst="1" lnType="XCBR_0"/>
          <LN prefix="" lnClass="CSWI" inst="1" lnType="CSWI_0"/>
        </LDevice>
      </Server>
    </AccessPoint>
  </IED>
  <DataTypeTemplates>
    <LNodeType id="LLN0_0" lnClass="LLN0">
      <DO name="Beh" type="ENS_Beh"/>
      <DO name="Health" type="ENS_Health"/>
      <DO name="NamPlt" type="LPL_LD"/>
      <DO name="Mod" type="ENC_Mod"/>
    </LNodeType>
    <LNodeType id="LPHD_0" lnClass="LPHD">
      <DO name="PhyNam" type="DPL"/>
      <DO name="PhyHealth" type="ENS_Health"/>
      <DO name="Proxy" type="SPS"/>
    </LNodeType>
    <LNodeType id="XCBR_0" lnClass="XCBR">
      <DO name="Beh" type="ENS_Beh"/>
      <DO name="Loc" type="SPS"/>
      <DO name="OpCnt" type="INS"/>
      <DO name="Pos" type="DPC_status"/>
      <DO name="BlkOpn" type="SPC_status"/>
      <DO name="BlkCls" type="SPC_status"/>
    </LNodeType>
    <LNodeType id="CSWI_0" lnClass="CSWI">
      <DO name="Beh" type="ENS_Beh"/>
      <DO name="Pos" type="DPC_direct"/>
    </LNodeType>
    <DOType id="ENS_Beh" cdc="ENS">
      <DA name="stVal" bType="Enum" type="BehaviourModeKind" fc="ST" dchg="true"/>
      <DA name="q" bType="Quality" fc="ST" qchg="true"/>
      <DA name="t" bType="Timestamp" fc="ST"/>
    </DOType>
    <DOType id="ENS_Health" cdc="ENS">
      <DA name="stVal" bType="Enum" type="HealthKind" fc="ST" dchg="true"/>
      <DA name="q" bType="Quality" fc="ST" qchg="true"/>
      <DA name="t" bType="Timestamp" fc="ST"/>
    </DOType>
    <DOType id="ENC_Mod" cdc="ENC">
      <DA name="stVal" bType="Enum" type="BehaviourModeKind" fc="ST" dchg="true"/>
      <DA name="q" bType="Quality" fc="ST" qchg="true"/>
      <DA name="t" bType="Timestamp" fc="ST"/>
      <DA name="ctlModel" bType="Enum" type="CtlModelKind" fc="CF"/>
    </DOType>
    <DOType id="LPL_LD" cdc="LPL">
      <DA name="vendor" bType="VisString255" fc="DC"/>
      <DA name="swRev" bType="VisString255" fc="DC"/>
      <DA name="d" bType="VisString255" fc="DC"/>
      <DA name="configRev" bType="VisString255" fc="DC"/>
      <DA name="ldNs" bType="VisString255" fc="EX"/>
    </DOType>
    <DOType id="DPL" cdc="DPL">
      <DA name="vendor" bType="VisString255" fc="DC"/>
      <DA name="hwRev" bType="VisString255" fc="DC"/>
      <DA name="swRev" bType="VisString255" fc="DC"/>
      <DA name="serNum" bType="VisString255" fc="DC"/>
      <DA name="model" bType="VisString255" fc="DC"/>
    </DOType>
    <DOType id="SPS" cdc="SPS">
      <DA name="stVal" bType="BOOLEAN" fc="ST" dchg="true"/>
      <DA name="q" bType="Quality" fc="ST" qchg="true"/>
      <DA name="t" bType="Timestamp" fc="ST"/>
    </DOType>
    <DOType id="INS" cdc="INS">
      <DA name="stVal" bType="INT32" fc="ST" dchg="true"/>
      <DA name="q" bType="Quality" fc="ST" qchg="true"/>
      <DA name="t" bType="Timestamp" fc="ST"/>
    </DOType>
    <DOType id="SPC_status" cdc="SPC">
      <DA name="stVal" bType="BOOLEAN" fc="ST" dchg="true"/>
      <DA name="q" bType="Quality" fc="ST" qchg="true"/>
      <DA name="t" bType="Timestamp" fc="ST"/>
      <DA name="ctlModel" bType="Enum" type="CtlModelKind" fc="CF">
        <Val>status-only</Val>
      </DA>
    </DOType>
    <DOType id="DPC_status" cdc="DPC">
      <DA name="stVal" bType="Dbpos" fc="ST" dchg="true"/>
      <DA name="q" bType="Quality" fc="ST" qchg="true"/>
      <DA name="t" bType="Timestamp" fc="ST"/>
      <DA name="ctlModel" bType="Enum" type="CtlModelKind" fc="CF">
        <Val>status-only</Val>
      </DA>
    </DOType>
    <DOType id="DPC_direct" cdc="DPC">
      <DA name="Oper" bType="Struct" type="DPC_Oper" fc="CO"/>
      <DA name="stVal" bType="Dbpos" fc="ST" dchg="true"/>
      <DA name="q" bType="Quality" fc="ST" qchg="true"/>
      <DA name="t" bType="Timestamp" fc="ST"/>
      <DA name="ctlModel" bType="Enum" type="CtlModelKind" fc="CF">
        <Val>direct-with-normal-security</Val>
      </DA>
    </DOType>
    <DAType id="DPC_Oper">
      <BDA name="ctlVal" bType="BOOLEAN"/>
      <BDA name="origin" bType="Struct" type="Originator"/>
      <BDA name="ctlNum" bType="INT8U"/>
      <BDA name="T" bType="Timestamp"/>
      <BDA name="Test" bType="BOOLEAN"/>
      <BDA name="Check" bType="Check"/>
    </DAType>
    <DAType id="Originator">
      <BDA name="orCat" bType="Enum" type="OriginatorCategoryKind"/>
      <BDA name="orIdent" bType="Octet64"/>
    </DAType>
    <EnumType id="BehaviourModeKind">
      <EnumVal ord="1">on</EnumVal>
      <EnumVal ord="2">on-blocked</EnumVal>
      <EnumVal ord="3">test</EnumVal>
      <EnumVal ord="4">test/blocked</EnumVal>
      <EnumVal ord="5">off</EnumVal>
    </EnumType>
    <EnumType id="HealthKind">
      <EnumVal ord="1">Ok</EnumVal>
      <EnumVal ord="2">Warning</EnumVal>
      <EnumVal ord="3">Alarm</EnumVal>
    </EnumType>
    <EnumType id="CtlModelKind">
      <EnumVal ord="0">status-only</EnumVal>
      <EnumVal ord="1">direct-with-normal-security</EnumVal>
      <EnumVal ord="2">sbo-with-normal-security</EnumVal>
      <EnumVal ord="3">direct-with-enhanced-security</EnumVal>
      <EnumVal ord="4">sbo-with-enhanced-security</EnumVal>
    </EnumType>
    <EnumType id="OriginatorCategoryKind">
      <EnumVal ord="0">not-supported</EnumVal>
      <EnumVal ord="1">bay-control</EnumVal>
      <EnumVal ord="2">station-control</EnumVal>
      <EnumVal ord="3">remote-control</EnumVal>
      <EnumVal ord="4">automatic-bay</EnumVal>
      <EnumVal ord="5">automatic-station</EnumVal>
      <EnumVal ord="6">automatic-remote</EnumVal>
      <EnumVal ord="7">maintenance</EnumVal>
      <EnumVal ord="8">process</EnumVal>
    </EnumType>
  </DataTypeTemplates>
</SCL>
