-- Table 1: Train Info

CREATE TABLE TrainInfo (
     TrainNumber           NUMBER(10) PRIMARY KEY,
     TrainName             VARCHAR2(100),
     TrainType             VARCHAR2(50),
     SourceStation         VARCHAR2(100),
     DestinationStation    VARCHAR2(100)
     );
     
     

--Table 2: Accident Info::
CREATE TABLE AccidentInfo (
    AccidentID VARCHAR2(10) PRIMARY KEY,
    TrainNumber NUMBER(10),
    AccidentDate DATE,
    Location VARCHAR2(100),
    Reason VARCHAR2(100),
    CONSTRAINT fk_train FOREIGN KEY (TrainNumber) REFERENCES TrainInfo (TrainNumber)
    );



-- Table 3: Casualty Info
CREATE TABLE CasualtyInfo (
    AccidentID   VARCHAR2(10),
    Deaths       NUMBER,
    Injuries     NUMBER,
    CONSTRAINT fk_accident FOREIGN KEY (AccidentID) REFERENCES AccidentInfo(AccidentID)
);




 