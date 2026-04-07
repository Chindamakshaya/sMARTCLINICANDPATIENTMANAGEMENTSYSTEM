package weka;

import java.io.BufferedReader;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.util.Random;

import weka.core.Instance;
import weka.core.Instances;
import weka.classifiers.functions.LinearRegression;
import weka.classifiers.Evaluation;
import weka.filters.Filter;
import weka.filters.unsupervised.attribute.NominalToBinary;

public class WekaRegressionAnalysis {

    public static void main(String[] args) {
        try {
            // 1. Load dataset using BufferedReader
            // UPDATE THIS PATH TO YOUR ACTUAL FILE LOCATION
            String filePath = "C:\\Users\\user\\Documents\\NetBeansProjects\\wekaregressionanalysis\\src\\wekaregressionanalysis\\promotions_booking_dataset_60_rows.arff";
            
            BufferedReader reader = new BufferedReader(new FileReader(filePath));
            Instances data = new Instances(reader);
            reader.close();

            // 2. Set target attribute (Booking Requests)
            if (data.numAttributes() == 0) {
                System.err.println("Error: Dataset has no attributes!");
                return;
            }
            
            data.setClassIndex(data.numAttributes() - 1);

            System.out.println("==============================================");
            System.out.println("DATASET LOADED SUCCESSFULLY");
            System.out.println("==============================================");
            System.out.println("Number of rows: " + data.numInstances());
            System.out.println("Number of attributes: " + data.numAttributes());
            System.out.println("Target attribute: " + data.classAttribute().name());
            System.out.println();

            // 3. Convert nominal Month to binary
            NominalToBinary ntb = new NominalToBinary();
            ntb.setInputFormat(data);
            Instances filteredData = Filter.useFilter(data, ntb);

            if (filteredData.numInstances() == 0) {
                System.err.println("Error: Filtered dataset is empty!");
                return;
            }
            
            filteredData.setClassIndex(filteredData.numAttributes() - 1);

            // 4. Train Linear Regression model
            LinearRegression model = new LinearRegression();
            model.buildClassifier(filteredData);

            System.out.println("==============================================");
            System.out.println("LINEAR REGRESSION MODEL");
            System.out.println("==============================================");
            System.out.println(model);
            System.out.println();

            // 5. Evaluate using 10-fold cross validation
            Evaluation eval = new Evaluation(filteredData);
            eval.crossValidateModel(model, filteredData, 10, new Random(1));

            System.out.println("==============================================");
            System.out.println("MODEL EVALUATION");
            System.out.println("==============================================");
            System.out.printf("Correlation Coefficient: %.4f%n", eval.correlationCoefficient());
            System.out.printf("Mean Absolute Error: %.4f%n", eval.meanAbsoluteError());
            System.out.printf("Root Mean Squared Error: %.4f%n", eval.rootMeanSquaredError());
            System.out.printf("Relative Absolute Error: %.4f%%%n", eval.relativeAbsoluteError());
            System.out.printf("Root Relative Squared Error: %.4f%%%n", eval.rootRelativeSquaredError());
            System.out.println();

            // 6. Forecast next year (2025)
            System.out.println("==============================================");
            System.out.println("PREDICTIONS FOR 2025");
            System.out.println("==============================================");

            String[] months = {"Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"};

            // Realistic projected promotion costs for 2025
            double[] promo2025 = {1050,1080,1120,1070,1090,1160,1210,1260,1320,1430,1540,1760};

            double totalNormal = 0;
            double totalIncreased = 0;

            for (int i = 0; i < months.length; i++) {
                double normalPrediction = predictBooking(filteredData, model, 2025, months[i], promo2025[i]);
                double increasedCost = promo2025[i] * 1.10;
                double increasedPrediction = predictBooking(filteredData, model, 2025, months[i], increasedCost);

                totalNormal += normalPrediction;
                totalIncreased += increasedPrediction;

                System.out.println(months[i] + " 2025");
                System.out.println("Promotions Cost: £" + promo2025[i]);
                System.out.println("Predicted Booking Requests: " + Math.round(normalPrediction));
                System.out.println("Promotions Cost (+10%): £" + Math.round(increasedCost));
                System.out.println("Predicted Booking Requests After 10% Increase: " + Math.round(increasedPrediction));
                System.out.println("----------------------------------------------");
            }

            System.out.println();
            System.out.println("==============================================");
            System.out.println("YEARLY SUMMARY");
            System.out.println("==============================================");
            System.out.println("Total Predicted Booking Requests for 2025: " + Math.round(totalNormal));
            System.out.println("Total Predicted Booking Requests with 10% Promotion Increase: " + Math.round(totalIncreased));
            System.out.println("Estimated Increase in Bookings: " + Math.round(totalIncreased - totalNormal));
            System.out.println("==============================================");

        } catch (FileNotFoundException e) {
            System.err.println("Error: Dataset file not found!");
            System.err.println("Please update the file path in the code.");
            e.printStackTrace();
        } catch (Exception e) {
            System.err.println("Error during analysis: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public static double predictBooking(Instances filteredData, LinearRegression model,
                                        int year, String month, double promoCost) throws Exception {

        // Create a blank instance by copying first row
        Instance newInstance = (Instance) filteredData.instance(0).copy();

        // Set all attributes to 0 first
        for (int i = 0; i < filteredData.numAttributes(); i++) {
            if (i != filteredData.classIndex()) {
                newInstance.setValue(i, 0);
            }
        }

        // Attach dataset structure
        newInstance.setDataset(filteredData);

        // Set year and promotions cost and month dummy variable
        for (int i = 0; i < filteredData.numAttributes(); i++) {
            String attrName = filteredData.attribute(i).name();

            if (attrName.equalsIgnoreCase("Year")) {
                newInstance.setValue(i, year);
            } 
            else if (attrName.toLowerCase().contains("promotions")) {
                newInstance.setValue(i, promoCost);
            } 
            else if (attrName.equalsIgnoreCase("Month=" + month)) {
                newInstance.setValue(i, 1);
            }
        }

        return model.classifyInstance(newInstance);
    }
}