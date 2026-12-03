FROM maven AS buildstage
RUN mkdir /opt/End-To-End_CI-CD_Pipeline 
WORKDIR /opt/End-To-End_CI-CD_Pipeline
COPY . .
RUN mvn clean install  


FROM tomcat
WORKDIR webapps
COPY --from=buildstage /opt/End-To-End_CI-CD_Pipeline/target/*.war .
RUN rm -rf ROOT && \
    mv *.war  ROOT.war
EXPOSE 8080
