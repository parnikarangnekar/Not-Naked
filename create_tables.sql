CREATE TABLE PartyType (
    PartyTypeID VARCHAR(255) PRIMARY KEY,
    Description VARCHAR(255) NOT NULL
);

CREATE TABLE Party (
    PartyID VARCHAR(255) PRIMARY KEY,
    PartyTypeID VARCHAR(255) NOT NULL,
    CreatedDate DATETIME NOT NULL,
    LastModifiedDate DATETIME NOT NULL,
    FOREIGN KEY (PartyTypeID) REFERENCES PartyType(PartyTypeID)
);

CREATE TABLE PartyIdentificationType (
    PartyIdentificationTypeID VARCHAR(255) PRIMARY KEY,
    Description VARCHAR(255) NOT NULL
);

CREATE TABLE PartyIdentification (
    PartyID VARCHAR(255),
    PartyIdentificationTypeID VARCHAR(255),
    IDValue VARCHAR(255) NOT NULL,
    FromDate DATETIME NOT NULL,
    ThruDate DATETIME,
    PRIMARY KEY (PartyID, PartyIdentificationTypeID, FromDate),
    FOREIGN KEY (PartyID) REFERENCES Party(PartyID) ,
    FOREIGN KEY (PartyIdentificationTypeID) REFERENCES PartyIdentificationType(PartyIdentificationTypeID)
);

CREATE TABLE PartyClassificationType (
    PartyClassificationTypeID VARCHAR(255) PRIMARY KEY,
    Description VARCHAR(255) NOT NULL
);

CREATE TABLE PartyClassification (
    PartyID VARCHAR(255),
    PartyClassificationTypeID VARCHAR(255) NOT NULL,
    FromDate DATETIME NOT DATETIME NOT NULL,
    ThruDate DATETIME,
    PRIMARY KEY (PartyID, PartyClassificationTypeID, FromDate),
    FOREIGN KEY (PartyID) REFERENCES Party(PartyID)
    FOREIGN KEY (PartyClassificationTypeID) REFERENCES PartyClassificationType(PartyClassificationTypeID)
);

CREATE TABLE Person (
    PartyID VARCHAR(255) PRIMARY KEY,
    FirstName VARCHAR(255) NOT NULL,
    LastName VARCHAR(255),
    MiddleName VARCHAR(255),
    DateOfBirth DATE,
    FOREIGN KEY (PartyID) REFERENCES Party(PartyID) 
);

CREATE TABLE PartyGroup (
    PartyID VARCHAR(255) PRIMARY KEY,
    GroupName VARCHAR(255) NOT NULL,
    FOREIGN KEY (PartyID) REFERENCES Party(PartyID) 
);

CREATE TABLE PartyRole (
    PartyID VARCHAR(255),
    RoleTypeID VARCHAR(255) NOT NULL,
    PRIMARY KEY (PartyID, RoleTypeID),
    FOREIGN KEY (PartyID) REFERENCES Party(PartyID) 
);

-- ---------------------------------------------------------------------
-- Contact Mechanism Tables
-- ---------------------------------------------------------------------

CREATE TABLE ContactMech (
    ContactMechID VARCHAR(255) PRIMARY KEY,
    ContactMechTypeID VARCHAR(255) NOT NULL,
    CreatedDate DATETIME NOT NULL
);

CREATE TABLE PartyContactMech (
    PartyID VARCHAR(255),
    ContactMechID VARCHAR(255),
    FromDate DATETIME NOT NULL,
    ThruDate DATETIME,
    PRIMARY KEY (PartyID, ContactMechID, FromDate),
    FOREIGN KEY (PartyID) REFERENCES Party(PartyID) ,
    FOREIGN KEY (ContactMechID) REFERENCES ContactMech(ContactMechID) 
);

CREATE TABLE PartyContactMechPurpose (
    PartyID VARCHAR(255),
    ContactMechID VARCHAR(255),
    FromDate DATETIME NOT NULL,
    ContactMechPurposeTypeID VARCHAR(255) NOT NULL,
    PRIMARY KEY (PartyID, ContactMechID, FromDate, ContactMechPurposeTypeID),
    FOREIGN KEY (PartyID, ContactMechID, FromDate) REFERENCES PartyContactMech(PartyID, ContactMechID, FromDate) 
);

CREATE TABLE PostalAddress (
    ContactMechID VARCHAR(255) PRIMARY KEY,
    Address1 VARCHAR(255),
    Address2 VARCHAR(255),
    City VARCHAR(255),
    Province VARCHAR(255),
    Country VARCHAR(255),
    PostalCode VARCHAR(255),
    FOREIGN KEY (ContactMechID) REFERENCES ContactMech(ContactMechID) 
);

CREATE TABLE TelecomNumber (
    ContactMechID VARCHAR(255) PRIMARY KEY,
    CountryCode VARCHAR(10),
    AreaCode VARCHAR(10),
    ContactNumber VARCHAR(255) NOT NULL,
    FOREIGN KEY (ContactMechID) REFERENCES ContactMech(ContactMechID) 
);


CREATE TABLE PartyPreference (
    PartyID VARCHAR(255),
    PreferenceTypeID VARCHAR(255) NOT NULL,
    PreferenceValue VARCHAR(255),
    PRIMARY KEY (PartyID, PreferenceTypeID),
    FOREIGN KEY (PartyID) REFERENCES Party(PartyID) 
);
