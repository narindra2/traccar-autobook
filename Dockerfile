FROM traccar/traccar:latest

# Override config for Render
RUN echo '<?xml version="1.0" encoding="UTF-8"?>\
<!DOCTYPE properties SYSTEM "http://java.sun.com/dtd/properties.dtd">\
<properties>\
    <entry key="web.port">8082</entry>\
    <entry key="web.address">0.0.0.0</entry>\
    <entry key="forward.url">https://autobbok-c8a2e0c91ff7.herokuapp.com/api/gps/traccar</entry>\
    <entry key="forward.enable">true</entry>\
</properties>' > /opt/traccar/conf/traccar.xml

EXPOSE 8082 5055
