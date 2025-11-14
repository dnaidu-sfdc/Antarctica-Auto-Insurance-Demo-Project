public with sharing class AAA_DomainTypes {

    public class RatingInput {
        public Integer driverAge;
        public Integer yearsLicensed;
        public Integer accidentsLast5;
        public Integer violationsLast5;
        public Integer vehicleYear;
        public String vehicleUsage;
        public Integer annualMileage;
        public Integer termMonths;
    }

    public class RatingBreakdown {
        public Decimal basePremium;
        public Decimal driverFactor;
        public Decimal vehicleFactor;
        public Decimal usageFactor;
        public Decimal mileageFactor;
        public Decimal termFactor;
        public Decimal totalPremium;

        public String explanation;
    }

}
