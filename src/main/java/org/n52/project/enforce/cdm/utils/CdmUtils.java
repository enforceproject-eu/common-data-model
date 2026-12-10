package org.n52.project.enforce.cdm.utils;

import org.springframework.beans.factory.annotation.Configurable;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

@Component
@Configurable
public class CdmUtils {

    @Value("${data.dir}")
    String dataDir;

    public CdmUtils() {
    }

    public String getDataDir() {
        return dataDir;
    }

}
