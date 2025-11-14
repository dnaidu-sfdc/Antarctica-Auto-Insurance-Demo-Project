public with sharing class AAA_RatingEngine {

    public static AAA_DomainTypes.RatingBreakdown rate(AAA_DomainTypes.RatingInput input) {
        AAA_DomainTypes.RatingBreakdown result = new AAA_DomainTypes.RatingBreakdown();
        result.basePremium = 500;

        Decimal ageFactor = 1;
        if (input.driverAge != null) {
            if (input.driverAge < 25) {
                ageFactor = 1.5;
            } else if (input.driverAge > 70) {
                ageFactor = 1.3;
            }
        }

        Decimal expFactor = 1;
        if (input.yearsLicensed != null) {
            if (input.yearsLicensed < 3) {
                expFactor = 1.4;
            } else if (input.yearsLicensed > 10) {
                expFactor = 0.9;
            }
        }

        Decimal lossFactor = 1 + (0.15 * (input.accidentsLast5 != null ? input.accidentsLast5 : 0))
                               + (0.1 * (input.violationsLast5 != null ? input.violationsLast5 : 0));

        result.driverFactor = ageFactor * expFactor * lossFactor;

        Integer currentYear = Date.today().year();
        Integer ageOfVehicle = currentYear - (input.vehicleYear != null ? input.vehicleYear : currentYear);
        Decimal vehicleAgeFactor = 1;
        if (ageOfVehicle <= 3) {
            vehicleAgeFactor = 1.2;
        } else if (ageOfVehicle > 10) {
            vehicleAgeFactor = 1.1;
        }
        result.vehicleFactor = vehicleAgeFactor;

        Decimal usageFactor = 1;
        if (input.vehicleUsage == 'Business') {
            usageFactor = 1.3;
        } else if (input.vehicleUsage == 'Commute') {
            usageFactor = 1.1;
        }
        result.usageFactor = usageFactor;

        Decimal mileageFactor = 1;
        if (input.annualMileage != null) {
            if (input.annualMileage > 25000) {
                mileageFactor = 1.3;
            } else if (input.annualMileage < 5000) {
                mileageFactor = 0.9;
            }
        }
        result.mileageFactor = mileageFactor;

        Decimal termFactor = 1;
        if (input.termMonths != null && input.termMonths < 12) {
            termFactor = 0.95;
        }
        result.termFactor = termFactor;

        result.totalPremium =
            result.basePremium *
            result.driverFactor *
            result.vehicleFactor *
            result.usageFactor *
            result.mileageFactor *
            result.termFactor;

        result.explanation =
            'Base: ' + result.basePremium +
            ', driverFactor=' + result.driverFactor +
            ', vehicleFactor=' + result.vehicleFactor +
            ', usageFactor=' + result.usageFactor +
            ', mileageFactor=' + result.mileageFactor +
            ', termFactor=' + result.termFactor +
            ', total=' + result.totalPremium;

        return result;
    }

}
