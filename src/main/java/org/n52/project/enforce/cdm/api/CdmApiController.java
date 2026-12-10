package org.n52.project.enforce.cdm.api;

import java.io.File;
import java.io.FileInputStream;
import java.io.Serializable;

import org.n52.project.enforce.cdm.CommonDataModelRepository;
import org.n52.project.enforce.cdm.utils.CdmUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.InputStreamResource;
import org.springframework.core.io.Resource;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.annotation.Generated;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;

@Generated(value = "org.openapitools.codegen.languages.SpringCodegen", date = "2026-11-11T11:21:39.342594600+01:00[Europe/Berlin]", comments = "Generator version: 7.25.0")
@Controller
@RequestMapping("${openapi.eNFORCECommonDataModelAccess.base-path:}")
public class CdmApiController implements CdmApi {
    
    private CommonDataModelRepository commonDataModelRepository;
    
    private CdmUtils utils;
    
    @Autowired
    public CdmApiController(CommonDataModelRepository commonDataModelRepository, CdmUtils utils) {
        this.commonDataModelRepository = commonDataModelRepository;
        this.utils = utils;
    }

    @Override
    public ResponseEntity<?> getCdmData(@Valid String filterExpression) {

        try {
        if(filterExpression != null && !filterExpression.isEmpty()) {
            return ResponseEntity.ok(commonDataModelRepository.getGeoJson(filterExpression));
        }else {
            return ResponseEntity.ok(commonDataModelRepository.getGeoJson());
        }
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(e.getMessage());
        }
    }

    @Override
    public ResponseEntity<?> getEvidenceData(@NotNull @Valid String path) {
        
        File resourceFile = new File(utils.getDataDir() + File.separatorChar + path);
        
        if(!resourceFile.exists()) {
            return ResponseEntity.badRequest().body(String.format("Resource with path %s not found.", path));
        }
        
        try {            
            return ResponseEntity.ok(new InputStreamResource(new FileInputStream(resourceFile)));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(e.getMessage());
        }
    }


}
