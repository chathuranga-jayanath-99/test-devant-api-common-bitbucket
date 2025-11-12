import ballerina/http;
import ballerina/log;

listener http:Listener httpDefaultListener = http:getDefaultListener();

service /test2 on httpDefaultListener {
    resource function get data() returns error|json {
        do {
            log:printInfo("resource test2");
        } on fail error err {
            // handle error
            return error("unhandled error", err);
        }
    }

}
